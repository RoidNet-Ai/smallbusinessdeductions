#!/usr/bin/env python3
"""Independent ASC read-back (read-only): version, build, releaseType,
availability count, screenshots, review notes, products, submission."""
import json, os, time, urllib.error, urllib.request
APP_ID = "6848825555"
def env(n): return (os.environ.get(n) or "").strip()
import jwt
key = env("ASC_KEY_P8")
if "\\n" in key: key = key.replace("\\n", "\n")
if "BEGIN" not in key:
    body = "".join(key.split())
    key = "-----BEGIN PRIVATE KEY-----\n" + "\n".join(body[i:i+64] for i in range(0, len(body), 64)) + "\n-----END PRIVATE KEY-----\n"
def mint():
    now = int(time.time())
    return jwt.encode({"iss": env("ASC_ISSUER_ID"), "iat": now, "exp": now + 900,
                      "aud": "appstoreconnect-v1"}, key, algorithm="ES256",
                     headers={"kid": env("ASC_KEY_ID"), "typ": "JWT"})
def asc(path):
    req = urllib.request.Request("https://api.appstoreconnect.apple.com" + path,
        headers={"Authorization": "Bearer " + mint(), "Accept": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        return e.code, {"error": e.read().decode("utf-8", "replace")[:300]}
s, app = asc(f"/v1/apps/{APP_ID}")
print("app", s, app.get("data", {}).get("attributes", {}).get("bundleId"), app.get("data", {}).get("attributes", {}).get("name"))
s, vers = asc(f"/v1/apps/{APP_ID}/appStoreVersions?limit=10&include=build")
vid = None
for v in vers.get("data", []):
    va = v.get("attributes", {})
    print("version", v["id"], va.get("versionString"), va.get("appStoreState"), va.get("releaseType"), "copyright", bool(va.get("copyright")))
    if va.get("appStoreState") in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED", "METADATA_REJECTED", "WAITING_FOR_REVIEW", "IN_REVIEW"):
        vid = v["id"]
for inc in vers.get("included", []):
    if inc.get("type") == "builds":
        ba = inc.get("attributes", {})
        print("attached build", inc["id"], ba.get("version"), ba.get("processingState"), "usesNonExemptEncryption", ba.get("usesNonExemptEncryption"), "expired", ba.get("expired"))
for path in (f"/v1/apps/{APP_ID}/appAvailabilityV2?include=territoryAvailabilities&limit%5BterritoryAvailabilities%5D=50",
             f"/v1/apps/{APP_ID}/appAvailabilityV2?include=territoryAvailabilities",
             f"/v1/appAvailabilityV2/{APP_ID}?include=territoryAvailabilities",
             f"/v1/appAvailabilities/{APP_ID}/territoryAvailabilities?limit=200",
             f"/v1/appAvailabilityV2/{APP_ID}/territoryAvailabilities?limit=200"):
    s, av = asc(path)
    terr = [i for i in av.get("included", []) if i.get("type") == "territoryAvailabilities"] or av.get("data", []) if isinstance(av.get("data"), list) else [i for i in av.get("included", []) if i.get("type") == "territoryAvailabilities"]
    avail = [x for x in terr if x.get("attributes", {}).get("available")]
    print("availability try", path, s, "territories", len(terr), "available", len(avail), "next", bool((av.get("links") or {}).get("next")))
    if terr:
        nxt = (av.get("links") or {}).get("next") or ""
        while nxt:
            s, page = asc(nxt.split("appstoreconnect.apple.com", 1)[-1])
            more = [i for i in page.get("included", []) if i.get("type") == "territoryAvailabilities"] or (page.get("data") if isinstance(page.get("data"), list) else [])
            terr += more
            nxt = (page.get("links") or {}).get("next") or ""
        avail = [x for x in terr if x.get("attributes", {}).get("available")]
        print("territories total", len(terr), "available", len(avail))
        break
s, locs = asc(f"/v1/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50")
for loc in locs.get("data", []):
    la = loc.get("attributes", {})
    s2, sets = asc(f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets?include=appScreenshots&limit=50")
    counts = {}
    for inc in sets.get("included", []):
        if inc.get("type") == "appScreenshots":
            counts["shots"] = counts.get("shots", 0) + 1
    for st in sets.get("data", []):
        counts[st.get("attributes", {}).get("screenshotDisplayType")] = len((st.get("relationships", {}).get("appScreenshots", {}).get("data") or []))
    print("localization", la.get("locale"), "name", la.get("name"), "screenshots", counts, "desc_len", len(la.get("description") or ""), "keywords_len", len(la.get("keywords") or ""))
s, rd = asc(f"/v1/appStoreVersions/{vid}/appStoreReviewDetail")
ra = rd.get("data", {}).get("attributes", {})
print("reviewDetail", s, "notes_len", len(ra.get("notes") or ""), "contactEmail", bool(ra.get("contactEmail")), "contactPhone", bool(ra.get("contactPhone")))
s, groups = asc(f"/v1/apps/{APP_ID}/subscriptionGroups?include=subscriptions&limit=50")
for g in groups.get("data", []):
    print("group", g["id"], g.get("attributes", {}).get("referenceName"))
for inc in groups.get("included", []):
    if inc.get("type") == "subscriptions":
        print("subscription", inc["id"], inc.get("attributes", {}).get("productId"), inc.get("attributes", {}).get("state"))
s, iaps = asc(f"/v1/apps/{APP_ID}/inAppPurchasesV2?limit=50")
for iap in iaps.get("data", []):
    print("iap", iap["id"], iap.get("attributes", {}).get("productId"), iap.get("attributes", {}).get("state"))
s, subs = asc(f"/v1/apps/{APP_ID}/reviewSubmissions?limit=20")
for x in subs.get("data", []):
    s2, items = asc(f"/v1/reviewSubmissions/{x['id']}/items?limit=50")
    kinds = [list((i.get("relationships") or {}).keys()) for i in items.get("data", [])]
    print("submission", x["id"], x.get("attributes", {}).get("state"), "items", len(items.get("data", [])), kinds)
print("READBACK DONE")
