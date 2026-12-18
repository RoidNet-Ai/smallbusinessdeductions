#!/usr/bin/env python3
"""Store images upload/readback for smallbusinessdeductions.

MODE=probe   ASC read-only discovery (sets/placements/refdata/products)
MODE=play    upload Play icon/feature/screenshots EN+AR, commit unsent
MODE=play-send  validate + commit changesNotSentForReview=false
MODE=asc     upload ASC screenshots/header/search/product review shots
MODE=readback  Play images + ASC placements/products summary
"""
import hashlib, json, os, sys, time, urllib.error, urllib.request, glob
MODE = os.environ.get("MODE", "probe")
APP_ID = "6848825555"
PACKAGE = "com.roidnet.smallbusinessdeductions"

def env(n): return (os.environ.get(n) or "").strip()

# ---------- Play ----------
def play_client():
    from google.oauth2 import service_account
    import google.auth.transport.requests as gtr
    creds = service_account.Credentials.from_service_account_info(
        json.loads(env("PLAY_SA_JSON")),
        scopes=["https://www.googleapis.com/auth/androidpublisher"])
    creds.refresh(gtr.Request())
    return creds.token

def play_call(tok, method, url, body=None, raw=None, ctype="application/json"):
    data = raw if raw is not None else (json.dumps(body).encode() if body is not None else None)
    req = urllib.request.Request(url, data=data, method=method, headers={
        "Authorization": "Bearer " + tok, "Content-Type": ctype, "Accept": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=600) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        rawb = e.read().decode("utf-8", "replace")
        try: return e.code, json.loads(rawb)
        except Exception: return e.code, {"raw": rawb[:600]}

PBASE = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PACKAGE}"
PUP = f"https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{PACKAGE}"

def play_images():
    tok = play_client()
    s, edit = play_call(tok, "POST", PBASE + "/edits", {}); assert s < 400, (s, edit)
    eid = edit["id"]; print("edit", eid, flush=True)
    for lang in ["en-US", "ar"]:
        base = f"fastlane/metadata/android/{lang}/images"
        jobs = [("icon", [f"{base}/icon.png"]),
                ("featureGraphic", [f"{base}/featureGraphic.png"]),
                ("phoneScreenshots", sorted(glob.glob(f"{base}/phoneScreenshots/*.png")))]
        for typ, files in jobs:
            assert files, (lang, typ)
            s, d = play_call(tok, "DELETE", f"{PBASE}/edits/{eid}/listings/{lang}/{typ}")
            print("delete", lang, typ, s, flush=True)
            for f in files:
                s, d = play_call(tok, "POST",
                    f"{PUP}/edits/{eid}/listings/{lang}/{typ}?uploadType=media",
                    raw=open(f, "rb").read(), ctype="image/png")
                print("upload", lang, typ, os.path.basename(f), s,
                      d.get("image", {}).get("id", json.dumps(d)[:200]), flush=True)
                assert s < 400, (f, d)
    s, val = play_call(tok, "POST", f"{PBASE}/edits/{eid}:validate", {})
    print("validate", s, "ok" if s < 400 else json.dumps(val)[:500], flush=True)
    assert s < 400
    s, com = play_call(tok, "POST", f"{PBASE}/edits/{eid}:commit", {})
    print("commit unsent", s, json.dumps(com)[:300], flush=True); assert s < 400
    play_readback(tok)

def play_readback(tok=None):
    tok = tok or play_client()
    s, edit = play_call(tok, "POST", PBASE + "/edits", {}); eid = edit["id"]
    for lang in ["en-US", "ar"]:
        for typ in ["icon", "featureGraphic", "phoneScreenshots"]:
            s, d = play_call(tok, "GET", f"{PBASE}/edits/{eid}/listings/{lang}/{typ}")
            imgs = d.get("images", [])
            print("readback", lang, typ, s, len(imgs),
                  [(i.get("id"), bool(i.get("url"))) for i in imgs][:3], flush=True)
    s, tr = play_call(tok, "GET", f"{PBASE}/edits/{eid}/tracks/production")
    print("readback production", s, json.dumps(tr)[:900], flush=True)
    play_call(tok, "DELETE", f"{PBASE}/edits/{eid}")

def play_send():
    tok = play_client()
    s, edit = play_call(tok, "POST", PBASE + "/edits", {}); eid = edit["id"]
    s, val = play_call(tok, "POST", f"{PBASE}/edits/{eid}:validate", {})
    print("validate", s, "ok" if s < 400 else json.dumps(val)[:500]); assert s < 400
    s, com = play_call(tok, "POST",
        f"{PBASE}/edits/{eid}:commit?changesNotSentForReview=false", {})
    print("commit send explicit false", s, json.dumps(com)[:400]); assert s < 400
    play_readback(tok)

# ---------- ASC ----------
import jwt
def asc_key():
    key = env("ASC_KEY_P8")
    if "\\n" in key: key = key.replace("\\n", "\n")
    if "BEGIN" not in key:
        body = "".join(key.split())
        key = "-----BEGIN PRIVATE KEY-----\n" + "\n".join(
            body[i:i+64] for i in range(0, len(body), 64)) + "\n-----END PRIVATE KEY-----\n"
    return key

def asc(method, path, body=None):
    now = int(time.time())
    tok = jwt.encode({"iss": env("ASC_ISSUER_ID"), "iat": now, "exp": now + 900,
                      "aud": "appstoreconnect-v1"}, asc_key(), algorithm="ES256",
                     headers={"kid": env("ASC_KEY_ID"), "typ": "JWT"})
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request("https://api.appstoreconnect.apple.com" + path,
        data=data, method=method, headers={"Authorization": "Bearer " + tok,
        "Accept": "application/json", "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=120) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        rawb = e.read().decode("utf-8", "replace")
        try:
            err = json.loads(rawb).get("errors", [{}])[0]
            return e.code, {"error": err.get("code"), "detail": err.get("detail"),
                            "source": err.get("source")}
        except Exception:
            return e.code, {"error": rawb[:400]}

def version_and_locs():
    s, vers = asc("GET", f"/v1/apps/{APP_ID}/appStoreVersions?limit=10")
    v = None
    for x in vers.get("data", []):
        a = x.get("attributes", {})
        print("version", x["id"], a.get("versionString"), a.get("appStoreState"),
              a.get("releaseType"))
        if a.get("appStoreState") in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED",
                                      "REJECTED", "METADATA_REJECTED"):
            v = x
    assert v, "no editable version"
    s, locs = asc("GET", f"/v1/appStoreVersions/{v['id']}/appStoreVersionLocalizations?limit=50")
    out = {}
    for l in locs.get("data", []):
        out[l["attributes"]["locale"]] = l["id"]
        print("loc", l["attributes"]["locale"], l["id"])
    return v["id"], out

def products():
    subs, iaps = [], []
    s, groups = asc("GET", f"/v1/apps/{APP_ID}/subscriptionGroups?include=subscriptions&limit=50")
    for inc in groups.get("included", []):
        if inc.get("type") == "subscriptions":
            subs.append(inc)
            print("sub", inc["id"], inc["attributes"].get("productId"),
                  inc["attributes"].get("state"))
    s, d = asc("GET", f"/v1/apps/{APP_ID}/inAppPurchasesV2?limit=50")
    for i in d.get("data", []):
        iaps.append(i)
        print("iap", i["id"], i["attributes"].get("productId"), i["attributes"].get("state"))
    return subs, iaps

def probe():
    vid, locs = version_and_locs()
    for locale, lid in locs.items():
        s, sets = asc("GET", f"/v1/appStoreVersionLocalizations/{lid}/appScreenshotSets?limit=50")
        print("screenshotSets", locale, s,
              [(x["id"], x["attributes"].get("screenshotDisplayType")) for x in sets.get("data", [])],
              sets if s >= 400 else "")
        s, pl = asc("GET", f"/v1/appStoreVersionLocalizations/{lid}/placements?limit=200")
        print("placements", locale, s, len(pl.get("data", [])),
              [(x["attributes"].get("placementType"), x["attributes"].get("placementGroup"),
                x["attributes"].get("state")) for x in pl.get("data", [])][:20],
              pl if s >= 400 else "")
    s, lib = asc("GET", f"/v1/apps/{APP_ID}/assetLibrary")
    print("assetLibrary", s, json.dumps(lib)[:400])
    s, ref = asc("GET", "/v1/appAssetLibraryRefData")
    print("refData", s, list(ref.keys()))
    txt = json.dumps(ref)
    print("refData len", len(txt))
    # print fragments around screenshot/creative placement types
    for kw in ["APP_SCREENSHOT", "PRODUCT_PAGE_HEADER_ASSET", "APP_STORE_SEARCH_RESULTS_ASSET",
               "1320", "1179", "2064", "CREATIVE_ASSETS"]:
        i = 0; n = 0
        while n < 3:
            i = txt.find(kw, i)
            if i < 0: break
            print("REF", kw, txt[max(0, i-250):i+350]); i += len(kw); n += 1
    subs, iaps = products()
    for p in subs:
        s, d = asc("GET", f"/v1/subscriptions/{p['id']}/appStoreReviewScreenshot")
        print("sub reviewShot", p["attributes"].get("productId"), s, bool(d.get("data")))
    for p in iaps:
        s, d = asc("GET", f"/v2/inAppPurchases/{p['id']}/appStoreReviewScreenshot")
        print("iap reviewShot", p["attributes"].get("productId"), s, bool(d.get("data")))

if MODE == "probe": probe()
elif MODE == "play": play_images()
elif MODE == "play-send": play_send()
elif MODE == "readback": play_readback(); probe()
elif MODE in ("asc", "probe2", "probe3", "fix-subs", "asc-submit", "fix-version"): pass
else: print("unknown MODE", MODE); sys.exit(2)

# ---------- ASC upload (appended; MODE=asc handled below) ----------
def upload_asset(path, category):
    data = open(path, "rb").read()
    body = {"data": {"type": "appAssetLibraryImages",
        "attributes": {"fileName": os.path.basename(path), "fileSize": len(data),
                       "category": category},
        "relationships": {"assetLibrary": {"data": {"type": "appAssetLibraries",
                                                    "id": APP_ID}}}}}
    s, d = asc("POST", "/v1/appAssetLibraryImages", body)
    print("reserve", path, category, s, d.get("data", {}).get("id") or d, flush=True)
    assert s < 400, d
    img = d["data"]; iid = img["id"]
    for op in img["attributes"].get("uploadOperations", []):
        chunk = data[op["offset"]:op["offset"] + op["length"]]
        req = urllib.request.Request(op["url"], data=chunk, method=op["method"],
            headers={h["name"]: h["value"] for h in op.get("requestHeaders", [])})
        with urllib.request.urlopen(req, timeout=300) as r:
            print(" put part", r.status, len(chunk), flush=True)
    s, d = asc("PATCH", f"/v1/appAssetLibraryImages/{iid}",
               {"data": {"type": "appAssetLibraryImages", "id": iid,
                         "attributes": {"uploaded": True}}})
    print(" commit", s, d.get("data", {}).get("attributes", {}).get("state") or d, flush=True)
    assert s < 400, d
    for _ in range(40):
        s, d = asc("GET", f"/v1/appAssetLibraryImages/{iid}")
        state = d.get("data", {}).get("attributes", {}).get("state")
        print(" state", state, flush=True)
        if state in ("PREPARE_FOR_SUBMISSION", "COMPLETE", "READY_FOR_REVIEW",
                     "WAITING_FOR_REVIEW", "APPROVED"):
            break
        if state in ("FAILED", "REJECTED"):
            raise AssertionError(f"asset {path} state {state}: {d}")
        time.sleep(5)
    return iid

def place(lid, iid, ptype, group):
    body = {"data": {"type": "appAssetLibraryPlacements",
        "attributes": {"placementType": ptype, "placementGroup": group},
        "relationships": {
            "appStoreVersionLocalization": {"data": {
                "type": "appStoreVersionLocalizations", "id": lid}},
            "image": {"data": {"type": "appAssetLibraryImages", "id": iid}}}}}
    s, d = asc("POST", "/v1/appAssetLibraryPlacements", body)
    print("place", ptype, group, s,
          d.get("data", {}).get("id") or d, flush=True)
    assert s < 400, d
    return d["data"]["id"]

def upload_review(path, endpoint, rtype, relname, reltype, pid):
    data = open(path, "rb").read()
    body = {"data": {"type": rtype,
        "attributes": {"fileName": os.path.basename(path), "fileSize": len(data)},
        "relationships": {relname: {"data": {"type": reltype, "id": pid}}}}}
    s, d = asc("POST", endpoint, body)
    print("review reserve", endpoint, os.path.basename(path), s,
          d.get("data", {}).get("id") or d, flush=True)
    assert s < 400, d
    img = d["data"]; iid = img["id"]
    for op in img["attributes"].get("uploadOperations", []):
        chunk = data[op["offset"]:op["offset"] + op["length"]]
        req = urllib.request.Request(op["url"], data=chunk, method=op["method"],
            headers={h["name"]: h["value"] for h in op.get("requestHeaders", [])})
        with urllib.request.urlopen(req, timeout=300) as r:
            print(" put part", r.status, len(chunk), flush=True)
    md5 = hashlib.md5(data).hexdigest()
    s, d = asc("PATCH", f"{endpoint}/{iid}",
               {"data": {"type": rtype, "id": iid,
                         "attributes": {"uploaded": True, "sourceFileChecksum": md5}}})
    print(" review commit", s, json.dumps(d)[:300], flush=True)
    assert s < 400, d
    return iid

def asc_images():
    vid, locs = version_and_locs()
    # clear existing placements first (idempotent rerun)
    for locale, lid in locs.items():
        s, pl = asc("GET", f"/v1/appStoreVersionLocalizations/{lid}/placements?limit=200")
        for p in pl.get("data", []):
            s, d = asc("DELETE", f"/v1/appAssetLibraryPlacements/{p['id']}")
            print("delete placement", locale, p["id"], s, flush=True)
    sets = [("designed", "IPHONE_DYNAMIC_ISLAND_LARGE_PROFILE"),
            ("designed-1179x2556", "IPHONE_DYNAMIC_ISLAND_MEDIUM_PROFILE"),
            ("ipad13", "IPAD_13_PROFILE")]
    for locale, lid in locs.items():
        for folder, group in sets:
            files = sorted(glob.glob(f"fastlane/screenshots/{locale}/{folder}/*.png"))
            print("set", locale, folder, group, len(files), flush=True)
            assert len(files) == 10, files
            for f in files:
                iid = upload_asset(f, "APP_SCREENSHOTS_AND_PREVIEWS")
                place(lid, iid, "APP_SCREENSHOT", group)
        lang = "en" if locale == "en-US" else "ar"
        for ptype, path in [("PRODUCT_PAGE_HEADER_ASSET", f"store/ios/header/header_{lang}.png"),
                            ("APP_STORE_SEARCH_RESULTS_ASSET", f"store/ios/search/search_{lang}.png")]:
            iid = upload_asset(path, "CREATIVE_ASSETS")
            place(lid, iid, ptype, "DEFAULT_PROFILE")
    subs, iaps = products()
    for p in subs:
        name = p["attributes"]["productId"].split(".")[-1]
        upload_review(f"store/review/{name}.png",
                      "/v1/subscriptionAppStoreReviewScreenshots",
                      "subscriptionAppStoreReviewScreenshots",
                      "subscription", "subscriptions", p["id"])
    for p in iaps:
        name = p["attributes"]["productId"].split(".")[-1]
        upload_review(f"store/review/{name}.png",
                      "/v1/inAppPurchaseAppStoreReviewScreenshots",
                      "inAppPurchaseAppStoreReviewScreenshots",
                      "inAppPurchaseV2", "inAppPurchases", p["id"])
    probe()

if MODE == "asc":
    asc_images()

def probe2():
    subs, iaps = products()
    s, groups = asc("GET", f"/v1/apps/{APP_ID}/subscriptionGroups?limit=50")
    for g in groups.get("data", []):
        print("group", g["id"], g["attributes"])
        s, d = asc("GET", f"/v1/subscriptionGroups/{g['id']}/subscriptionGroupLocalizations?limit=50")
        print(" groupLoc", s, [(x["attributes"].get("locale"), x["attributes"].get("name"),
              x["attributes"].get("customAppName")) for x in d.get("data", [])], d if s>=400 else "")
    for p in subs:
        pid = p["id"]; name = p["attributes"]["productId"]
        for label, path in [
            ("availability", f"/v1/subscriptions/{pid}/subscriptionAvailability?include=availableTerritories&limit[availableTerritories]=50"),
            ("prices", f"/v1/subscriptions/{pid}/prices?limit=50&include=subscriptionPricePoint,territory"),
            ("images", f"/v1/subscriptions/{pid}/images?limit=50"),
            ("introOffers", f"/v1/subscriptions/{pid}/introductoryOffers?limit=50"),
            ("versions", f"/v1/subscriptions/{pid}/versions?limit=50"),
        ]:
            s, d = asc("GET", path)
            data = d.get("data")
            if isinstance(data, list):
                summary = [(x.get("type"), x.get("attributes")) for x in data[:5]]
                print(name, label, s, "count", len(data), summary,
                      "included", len(d.get("included", [])))
            else:
                rels = (data or {}).get("relationships", {}) if isinstance(data, dict) else {}
                terr = rels.get("availableTerritories", {}).get("data", [])
                print(name, label, s, (data or {}).get("attributes") if isinstance(data, dict) else d,
                      "territoriesRel", len(terr), "included", len(d.get("included", [])))
    for p in iaps:
        pid = p["id"]; name = p["attributes"]["productId"]
        s, d = asc("GET", f"/v2/inAppPurchases/{pid}/inAppPurchaseAvailability?include=availableTerritories&limit[availableTerritories]=50")
        data = d.get("data") or {}
        terr = data.get("relationships", {}).get("availableTerritories", {}).get("data", [])
        print(name, "availability", s, data.get("attributes"), "territoriesRel", len(terr),
              "included", len(d.get("included", [])))

if MODE == "probe2":
    probe2()

def probe3():
    subs, iaps = products()
    for p in subs:
        pid = p["id"]; name = p["attributes"]["productId"]
        s, d = asc("GET", f"/v1/subscriptions/{pid}/prices?limit=200&include=subscriptionPricePoint,territory")
        print(name, "prices", s, len(d.get("data", [])),
              [(x["type"], x["id"], x.get("attributes")) for x in d.get("included", [])])
        # availability all pages
        terr = []
        path = f"/v1/subscriptions/{pid}/subscriptionAvailability/availableTerritories?limit=200"
        s, d = asc("GET", path)
        print(name, "availTerritories direct", s, len(d.get("data", [])),
              [x["id"] for x in d.get("data", [])][:10], d if s >= 400 else "")
        s, d = asc("GET", f"/v1/subscriptions/{pid}/subscriptionLocalizations?limit=50")
        for l in d.get("data", []):
            print(name, "loc", l["attributes"])
        # version localizations/images
        s, vs = asc("GET", f"/v1/subscriptions/{pid}/versions?limit=10")
        for v in vs.get("data", []):
            s, d = asc("GET", f"/v2/subscriptionVersions/{v['id']}/localizations?limit=50")
            print(name, "versionLoc", s, [x.get("attributes") for x in d.get("data", [])], d if s>=400 else "")
            s, d = asc("GET", f"/v2/subscriptionVersions/{v['id']}/images?limit=50")
            print(name, "versionImages", s, len(d.get("data", [])), d if s>=400 else "")

if MODE == "probe3":
    probe3()

def fix_subs():
    s, terr = asc("GET", "/v1/territories?limit=200")
    tids = [t["id"] for t in terr.get("data", [])]
    print("territories", s, len(tids))
    subs, iaps = products()
    for p in subs:
        pid = p["id"]; name = p["attributes"]["productId"]
        # availability: all territories
        body = {"data": {"type": "subscriptionAvailabilities",
            "attributes": {"availableInNewTerritories": True},
            "relationships": {
                "subscription": {"data": {"type": "subscriptions", "id": pid}},
                "availableTerritories": {"data": [
                    {"type": "territories", "id": t} for t in tids]}}}}
        s, d = asc("POST", "/v1/subscriptionAvailabilities", body)
        print(name, "availability POST", s, json.dumps(d)[:300], flush=True)
        # prices: equalize from USA price point
        s, prices = asc("GET", f"/v1/subscriptions/{pid}/prices?limit=200&include=subscriptionPricePoint,territory")
        have = set()
        usa_pp = None
        inc = {x["id"]: x for x in prices.get("included", [])}
        for row in prices.get("data", []):
            rel = row.get("relationships", {})
            t = rel.get("territory", {}).get("data", {}).get("id")
            if t: have.add(t)
            pp = rel.get("subscriptionPricePoint", {}).get("data", {}).get("id")
            if t == "USA": usa_pp = pp
        print(name, "prices have", len(have), sorted(have)[:5], "usa_pp", bool(usa_pp))
        assert usa_pp
        eq = []
        path = f"/v1/subscriptionPricePoints/{usa_pp}/equalizations?limit=200"
        while path:
            s, d = asc("GET", path)
            assert s < 400, d
            eq += d.get("data", [])
            nxt = d.get("links", {}).get("next")
            path = nxt.replace("https://api.appstoreconnect.apple.com", "") if nxt else None
        print(name, "equalizations", len(eq), flush=True)
        made = skipped = failed = 0
        for pp in eq:
            # territory from price point id payload is opaque; use relationships if present
            t = pp.get("relationships", {}).get("territory", {}).get("data", {}).get("id")
            if t and t in have:
                skipped += 1; continue
            body = {"data": {"type": "subscriptionPrices",
                "attributes": {"startDate": None, "preserveCurrentPrice": False},
                "relationships": {
                    "subscription": {"data": {"type": "subscriptions", "id": pid}},
                    "subscriptionPricePoint": {"data": {
                        "type": "subscriptionPricePoints", "id": pp["id"]}}}}}
            s, d = asc("POST", "/v1/subscriptionPrices", body)
            if s < 400: made += 1
            else:
                failed += 1
                if failed <= 3: print(name, "price POST fail", s, d, flush=True)
        print(name, "prices made", made, "skipped", skipped, "failed", failed, flush=True)
    probe2()

if MODE == "fix-subs":
    fix_subs()

if MODE == "asc-submit":
    os.environ["SUBMIT"] = "true"
    os.environ["BUILD_NUMBER"] = "6"
    exec(compile(open("tools/asc_submit.py").read(), "tools/asc_submit.py", "exec"),
         {"__name__": "__main__"})

def fix_version():
    vid, locs = version_and_locs()
    for label, path in [
        ("appDataUsages", f"/v1/apps/{APP_ID}/appDataUsages?limit=50"),
        ("appPriceSchedule", f"/v1/apps/{APP_ID}/appPriceSchedule?include=baseTerritory,manualPrices,automaticPrices"),
        ("appInfos", f"/v1/apps/{APP_ID}/appInfos?limit=10"),
        ("compliance", f"/v1/apps/{APP_ID}/complianceForms?limit=50"),
        ("builds", f"/v1/builds?filter[app]={APP_ID}&limit=10&sort=-uploadedDate"),
    ]:
        s, d = asc("GET", path)
        print(label, s, json.dumps(d)[:900], flush=True)
    # encryption declaration on build 6
    s, builds = asc("GET", f"/v1/builds?filter[app]={APP_ID}&limit=10&sort=-uploadedDate")
    for b in builds.get("data", []):
        if b["attributes"].get("version") == "6":
            s, d = asc("PATCH", f"/v1/builds/{b['id']}",
                {"data": {"type": "builds", "id": b["id"],
                          "attributes": {"usesNonExemptEncryption": False}}})
            print("build encryption PATCH", s, json.dumps(d)[:400], flush=True)
    # free app pricing
    s, pts = asc("GET", f"/v1/apps/{APP_ID}/appPricePoints?filter[territory]=USA&limit=200")
    free = None
    for p in pts.get("data", []):
        if str(p["attributes"].get("customerPrice")) in ("0", "0.0", "0.00"):
            free = p["id"]
    print("free price point", s, free, "points", len(pts.get("data", [])))
    if free:
        body = {"data": {"type": "appPriceSchedules",
            "relationships": {
                "app": {"data": {"type": "apps", "id": APP_ID}},
                "baseTerritory": {"data": {"type": "territories", "id": "USA"}},
                "manualPrices": {"data": [{"type": "appPrices", "id": "${new-price}"}]}}},
            "included": [{"type": "appPrices", "id": "${new-price}",
                "attributes": {"startDate": None},
                "relationships": {"appPricePoint": {"data": {
                    "type": "appPricePoints", "id": free}}}}]}
        s, d = asc("POST", "/v1/appPriceSchedules", body)
        print("appPriceSchedule POST", s, json.dumps(d)[:600], flush=True)
    s, d = asc("GET", f"/v1/apps/{APP_ID}/appPriceSchedule?include=baseTerritory,manualPrices")
    print("appPriceSchedule readback", s, json.dumps(d)[:600])

if MODE == "fix-version":
    fix_version()
