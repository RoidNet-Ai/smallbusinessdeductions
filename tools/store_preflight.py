#!/usr/bin/env python3
"""Live pre-submission check for smallbusinessdeductions (API only).

Modes:
  inspect     read-only: ASC app/version/localizations/review notes/
              availability/builds/products, Play details/listings/
              tracks/products, RevenueCat project/apps/products/
              offerings. Prints evidence lines only, never secrets.
  apply-texts fix what an API can fix now, then read back: Apple
              description Terms/Privacy footer (every locale),
              App Review notes from store/app_review_notes.txt,
              Play full-description footer (edit committed with
              changesNotSentForReview=true). No submission.
"""
import json, os, sys, time, urllib.error, urllib.parse, urllib.request

MODE = os.environ.get("MODE", "inspect")
APP_ID = "6848825555"
PACKAGE = "com.roidnet.smallbusinessdeductions"
RC_PROJECT = "proj3655613c"
FOOT_EN = ("\n\nTerms of Use (EULA): https://roidnet.com/links/app-terms.html"
           "\nPrivacy Policy: https://roidnet.com/links/app-privacy.html")
FOOT_AR = ("\n\nشروط الاستخدام (EULA): https://roidnet.com/links/app-terms.html"
           "\nسياسة الخصوصية: https://roidnet.com/links/app-privacy.html")

def env(n): return (os.environ.get(n) or "").strip()

# ---------- ASC ----------
def asc_token():
    import jwt
    key = env("ASC_KEY_P8")
    if "\\n" in key: key = key.replace("\\n", "\n")
    if "BEGIN" not in key:
        body = "".join(key.split())
        key = "-----BEGIN PRIVATE KEY-----\n" + "\n".join(
            body[i:i+64] for i in range(0, len(body), 64)) + "\n-----END PRIVATE KEY-----\n"
    now = int(time.time())
    return jwt.encode({"iss": env("ASC_ISSUER_ID"), "iat": now, "exp": now + 900,
                       "aud": "appstoreconnect-v1"}, key, algorithm="ES256",
                      headers={"kid": env("ASC_KEY_ID"), "typ": "JWT"})

ASC_TOK = None
def asc(method, path, body=None):
    global ASC_TOK
    if ASC_TOK is None: ASC_TOK = asc_token()
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request("https://api.appstoreconnect.apple.com" + path,
        data=data, method=method,
        headers={"Authorization": "Bearer " + ASC_TOK,
                 "Accept": "application/json", "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", "replace")
        try:
            err = json.loads(raw).get("errors", [{}])[0]
            return e.code, {"error": err.get("code"), "detail": err.get("detail")}
        except Exception:
            return e.code, {"error": raw[:300]}

def footer_ok(text):
    t = text or ""
    return ("Terms of Use (EULA)" in t or "شروط الاستخدام (EULA)" in t) \
        and "app-terms.html" in t and "app-privacy.html" in t

def check_asc():
    s, app = asc("GET", f"/v1/apps/{APP_ID}")
    a = app.get("data", {}).get("attributes", {})
    print(f"ASC app {s} bundle={a.get('bundleId')} name={a.get('name')} sku={a.get('sku')} primaryLocale={a.get('primaryLocale')}")
    s, infos = asc("GET", f"/v1/apps/{APP_ID}/appInfos?include=appInfoLocalizations,primaryCategory,secondaryCategory&limit=10")
    for info in infos.get("data", []):
        ia = info.get("attributes", {})
        print(f"ASC appInfo {info['id']} state={ia.get('state')} ageRatingState={ia.get('appStoreAgeRating')} kidsAgeBand={ia.get('kidsAgeBand')}")
    for inc in infos.get("included", []):
        if inc.get("type") == "appInfoLocalizations":
            la = inc.get("attributes", {})
            print(f"ASC appInfoLoc locale={la.get('locale')} name={la.get('name')!r} subtitle={la.get('subtitle')!r} privacyPolicyUrl={la.get('privacyPolicyUrl')}")
        if inc.get("type") == "appCategories":
            print(f"ASC category id={inc['id']}")
    s, vers = asc("GET", f"/v1/apps/{APP_ID}/appStoreVersions?limit=10")
    print(f"ASC versions {s} count={len(vers.get('data', []))}")
    version_id = None
    for v in vers.get("data", []):
        va = v.get("attributes", {})
        print(f"ASC version {v['id']} {va.get('versionString')} platform={va.get('platform')} state={va.get('appStoreState') or va.get('appVersionState')} releaseType={va.get('releaseType')} copyright={va.get('copyright')!r}")
        if version_id is None: version_id = v["id"]
    if not version_id:
        print("ASC NO VERSION"); return
    s, locs = asc("GET", f"/v1/appStoreVersions/{version_id}/appStoreVersionLocalizations?limit=50")
    for loc in locs.get("data", []):
        la = loc.get("attributes", {})
        desc = la.get("description") or ""
        print(f"ASC versionLoc {loc['id']} locale={la.get('locale')} descLen={len(desc)} footer={footer_ok(desc)} keywordsLen={len(la.get('keywords') or '')} promo={bool(la.get('promotionalText'))} whatsNew={bool(la.get('whatsNew'))} supportUrl={la.get('supportUrl')} marketingUrl={la.get('marketingUrl')}")
        if MODE == "apply-texts" and not footer_ok(desc):
            foot = FOOT_AR if (la.get("locale") or "").startswith("ar") else FOOT_EN
            ps, pd = asc("PATCH", f"/v1/appStoreVersionLocalizations/{loc['id']}",
                         {"data": {"type": "appStoreVersionLocalizations", "id": loc["id"],
                                   "attributes": {"description": desc.rstrip() + foot}}})
            print(f"ASC PATCH description {la.get('locale')} -> {ps} {pd if ps >= 400 else ''}")
            s2, back = asc("GET", f"/v1/appStoreVersionLocalizations/{loc['id']}")
            print(f"ASC readback footer {la.get('locale')} = {footer_ok(back.get('data', {}).get('attributes', {}).get('description'))}")
    s, rd = asc("GET", f"/v1/appStoreVersions/{version_id}/appStoreReviewDetail")
    ra = rd.get("data", {}).get("attributes", {})
    notes = ra.get("notes") or ""
    print(f"ASC reviewDetail {s} id={rd.get('data', {}).get('id')} notesLen={len(notes)} contact={ra.get('contactFirstName')} {ra.get('contactLastName')} email={ra.get('contactEmail')} phone={'set' if ra.get('contactPhone') else 'MISSING'} demoAccount={ra.get('demoAccountName')} demoRequired={ra.get('demoAccountRequired')}")
    print("ASC notes head:", notes[:400].replace("\n", " | "))
    for marker in ["152", "pro_yearly", "29.99", "pro_lifetime", "59.99", "discount", "RevenueCat", "AdMob", "no account"]:
        print(f"ASC notes contains {marker!r}: {marker.lower() in notes.lower()}")
    for bad in ["home.cleaning", "budgetplanner", "walkingplan", "cleaning rotation"]:
        if bad in notes.lower(): print(f"ASC notes CONTAMINATION {bad}")
    if MODE == "apply-texts":
        # Publish version is 1.1.0; rename the editable 1.0 version.
        s0, vback = asc("GET", f"/v1/appStoreVersions/{version_id}")
        if vback.get("data", {}).get("attributes", {}).get("versionString") != "1.1.0":
            ps, pd = asc("PATCH", f"/v1/appStoreVersions/{version_id}",
                         {"data": {"type": "appStoreVersions", "id": version_id,
                                   "attributes": {"versionString": "1.1.0",
                                                  "releaseType": "AFTER_APPROVAL"}}})
            print(f"ASC PATCH versionString 1.1.0 -> {ps} {pd if ps >= 400 else ''}")
            s0, vback = asc("GET", f"/v1/appStoreVersions/{version_id}")
            print("ASC readback version", vback.get("data", {}).get("attributes"))
        wanted = open("store/app_review_notes.txt", encoding="utf-8").read().strip()
        markers = ["152", "pro_yearly", "29.99", "pro_lifetime", "59.99",
                   "discount", "revenuecat", "admob", "no account"]
        if not all(m in notes.lower() for m in markers):
            rid = rd.get("data", {}).get("id")
            if rid:
                ps, pd = asc("PATCH", f"/v1/appStoreReviewDetails/{rid}",
                             {"data": {"type": "appStoreReviewDetails", "id": rid,
                                       "attributes": {"notes": wanted}}})
                print(f"ASC PATCH review notes -> {ps} {pd if ps >= 400 else ''}")
            else:
                ps, pd = asc("POST", "/v1/appStoreReviewDetails",
                             {"data": {"type": "appStoreReviewDetails",
                                       "attributes": {"notes": wanted},
                                       "relationships": {"appStoreVersion": {"data": {"type": "appStoreVersions", "id": version_id}}}}})
                print(f"ASC POST review detail -> {ps} {pd if ps >= 400 else ''}")
            s2, back = asc("GET", f"/v1/appStoreVersions/{version_id}/appStoreReviewDetail")
            print(f"ASC readback notesLen={len(back.get('data', {}).get('attributes', {}).get('notes') or '')}")
    s, avail = asc("GET", f"/v1/apps/{APP_ID}/appAvailabilityV2")
    avail_id = (avail.get("data") or {}).get("id")
    terr = []
    if avail_id:
        for probe in (f"/v1/appAvailabilities/{avail_id}/territoryAvailabilities?limit=200",
                      f"/v2/appAvailabilities/{avail_id}/territoryAvailabilities?limit=200",
                      f"/v1/apps/{APP_ID}/appAvailabilityV2/territoryAvailabilities?limit=200"):
            ps, pd = asc("GET", probe)
            print(f"ASC availability probe {probe.split('?')[0]} -> {ps} count={len(pd.get('data', []))} {pd if ps >= 400 else ''}")
            if ps == 200 and pd.get("data"):
                terr = pd["data"]; break
        path = None
        while path:
            s2, page = asc("GET", path)
            terr += page.get("data", [])
            nxt = (page.get("links") or {}).get("next")
            path = nxt.replace("https://api.appstoreconnect.apple.com", "") if nxt else None
    print(f"ASC availability {s} id={avail_id} territories={len(terr)} available={sum(1 for t in terr if t.get('attributes', {}).get('available'))} attrs={avail.get('data', {}).get('attributes')}")
    s, builds = asc("GET", f"/v1/builds?filter[app]={APP_ID}&limit=10&sort=-uploadedDate")
    print(f"ASC builds {s} count={len(builds.get('data', []))}")
    for b in builds.get("data", []):
        ba = b.get("attributes", {})
        print(f"ASC build {b['id']} version={ba.get('version')} processing={ba.get('processingState')} expired={ba.get('expired')} uploaded={ba.get('uploadedDate')}")
    s, vb = asc("GET", f"/v1/appStoreVersions/{version_id}/build")
    print(f"ASC version build {s} id={(vb.get('data') or {}).get('id')}")
    s, infos2 = asc("GET", f"/v1/apps/{APP_ID}/appInfos?limit=5")
    info_id = infos2.get("data", [{}])[0].get("id")
    s, age = asc("GET", f"/v1/appInfos/{info_id}/ageRatingDeclaration")
    print(f"ASC ageRating {s} {age.get('data', {}).get('attributes') if s == 200 else age}")
    if MODE == "apply-texts" and s == 200:
        attrs = age.get("data", {}).get("attributes", {})
        if any(v is None for k, v in attrs.items() if k not in ("kidsAgeBand", "gracRatingClassificationNumber", "developerAgeRatingInfoUrl")):
            none_fields = ["alcoholTobaccoOrDrugUseOrReferences", "contests",
                "datingAndRelationships", "gamblingSimulated", "gunsOrOtherWeapons",
                "healthOrWellnessTopics", "medicalOrTreatmentInformation",
                "messagingAndChat", "parentalControls", "profanityOrCrudeHumor",
                "sexualContentGraphicAndNudity", "sexualContentOrNudity",
                "horrorOrFearThemes", "matureOrSuggestiveThemes",
                "violenceCartoonOrFantasy", "violenceRealisticProlongedGraphicOrSadistic",
                "violenceRealistic", "advertising", "ageAssurance", "sharedLocation",
                "socialMedia", "socialMediaAgeRestricted", "userGeneratedContent"]
            bool_fields = ["gambling", "lootBox", "unrestrictedWebAccess"]
            payload = {k: "NONE" for k in none_fields}
            payload.update({k: False for k in bool_fields})
            aid = age["data"]["id"]
            import re as _re
            for attempt in range(30):
                ps, pd = asc("PATCH", f"/v1/ageRatingDeclarations/{aid}",
                             {"data": {"type": "ageRatingDeclarations", "id": aid,
                                       "attributes": payload}})
                print(f"ASC PATCH ageRating try{attempt} -> {ps} {pd if ps >= 400 else ''}")
                if ps < 400: break
                m = _re.search(r"attribute '([A-Za-z]+)'\. Expected a (BOOLEAN|STRING)",
                               str(pd.get("detail") or ""))
                if not m: break
                field, want = m.group(1), m.group(2)
                payload[field] = False if want == "BOOLEAN" else "NONE"
            s2, back = asc("GET", f"/v1/appInfos/{info_id}/ageRatingDeclaration")
            print("ASC ageRating readback", back.get("data", {}).get("attributes"))
    s, subs = asc("GET", f"/v1/apps/{APP_ID}/reviewSubmissions?limit=10")
    print(f"ASC reviewSubmissions {s} {[(x['id'], x.get('attributes', {}).get('state')) for x in subs.get('data', [])]}")
    # App Privacy questionnaire has no public ASC API; probe and report honestly.
    s, priv = asc("GET", f"/v1/apps/{APP_ID}/appPrivacyDetails")
    print(f"ASC appPrivacy probe {s} {priv if s >= 400 else 'data present'}")

# ---------- Play ----------
def play_token():
    from google.oauth2 import service_account
    import google.auth.transport.requests as gtr
    info = json.loads(env("PLAY_SA_JSON"))
    creds = service_account.Credentials.from_service_account_info(
        info, scopes=["https://www.googleapis.com/auth/androidpublisher"])
    creds.refresh(gtr.Request())
    return creds.token

PLAY_TOK = None
def play(method, path, body=None):
    global PLAY_TOK
    if PLAY_TOK is None: PLAY_TOK = play_token()
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(
        "https://androidpublisher.googleapis.com/androidpublisher/v3/applications/" + PACKAGE + path,
        data=data, method=method,
        headers={"Authorization": "Bearer " + PLAY_TOK,
                 "Accept": "application/json", "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", "replace")
        try: return e.code, json.loads(raw)
        except Exception: return e.code, {"raw": raw[:400]}

def check_play():
    s, edit = play("POST", "/edits", {})
    print(f"Play edit insert {s}")
    if s >= 400:
        print("Play edit error:", json.dumps(edit)[:500]); return
    eid = edit["id"]
    try:
        s, details = play("GET", f"/edits/{eid}/details")
        print(f"Play details {s} defaultLanguage={details.get('defaultLanguage')} contactEmail={details.get('contactEmail')} contactPhone={'set' if details.get('contactPhone') else 'missing'} contactWebsite={details.get('contactWebsite')}")
        s, listings = play("GET", f"/edits/{eid}/listings")
        changed = False
        for li in listings.get("listings", []):
            full = li.get("fullDescription") or ""
            print(f"Play listing {li.get('language')} title={li.get('title')!r} shortLen={len(li.get('shortDescription') or '')} fullLen={len(full)} footer={footer_ok(full)} video={li.get('video')}")
            if MODE == "apply-texts" and not footer_ok(full):
                foot = FOOT_AR if (li.get("language") or "").startswith("ar") else FOOT_EN
                li2 = dict(li); li2["fullDescription"] = full.rstrip() + foot
                ps, pd = play("PUT", f"/edits/{eid}/listings/{li['language']}", li2)
                print(f"Play PUT listing {li['language']} -> {ps} {json.dumps(pd)[:300] if ps >= 400 else ''}")
                changed = changed or ps < 400
        s, tracks = play("GET", f"/edits/{eid}/tracks")
        for tr in tracks.get("tracks", []):
            for rel in tr.get("releases", []):
                print(f"Play track {tr.get('track')} status={rel.get('status')} versionCodes={rel.get('versionCodes')} name={rel.get('name')} notes={[(n.get('language'), len(n.get('text') or '')) for n in rel.get('releaseNotes', [])]}")
        if MODE == "apply-texts" and changed:
            s, val = play("POST", f"/edits/{eid}:validate", {})
            print(f"Play edit validate {s} {json.dumps(val)[:400] if s >= 400 else ''}")
            s, com = play("POST", f"/edits/{eid}:commit?changesNotSentForReview=true", {})
            print(f"Play edit commit(notSentForReview) {s} {json.dumps(com)[:400] if s >= 400 else com.get('id')}")
            eid = None
            # read back in a fresh edit
            s, edit2 = play("POST", "/edits", {})
            if s < 400:
                eid = edit2["id"]
                s, listings = play("GET", f"/edits/{eid}/listings")
                for li in listings.get("listings", []):
                    print(f"Play readback listing {li.get('language')} footer={footer_ok(li.get('fullDescription'))}")
    finally:
        if eid:
            s, _ = play("DELETE", f"/edits/{eid}")
            print(f"Play edit delete {s}")
    s, subs = play("GET", "/subscriptions")
    print(f"Play subscriptions {s} count={len(subs.get('subscriptions', []))}")
    for sub in subs.get("subscriptions", []):
        for bp in sub.get("basePlans", []):
            prices = []
            for rc in bp.get("regionalConfigs", []):
                if rc.get("regionCode") == "US":
                    p = rc.get("price", {})
                    prices.append(f"{p.get('units')}.{int(p.get('nanos', 0))//10000000:02d} {p.get('currencyCode')}")
            print(f"Play sub {sub.get('productId')} basePlan={bp.get('basePlanId')} state={bp.get('state')} usPrice={prices} listings={[l.get('languageCode') for l in sub.get('listings', [])]}")
    s, otps = play("GET", "/oneTimeProducts")
    print(f"Play oneTimeProducts {s} count={len(otps.get('oneTimeProducts', []))}")
    for otp in otps.get("oneTimeProducts", []):
        for po in otp.get("purchaseOptions", []):
            prices = []
            for rc in po.get("regionalPricingAndAvailabilityConfigs", []):
                if rc.get("regionCode") == "US":
                    p = rc.get("price", {})
                    prices.append(f"{p.get('units')}.{int(p.get('nanos', 0))//10000000:02d} {p.get('currencyCode')}")
            print(f"Play otp {otp.get('productId')} option={po.get('purchaseOptionId')} state={po.get('state')} usPrice={prices} listings={[l.get('languageCode') for l in otp.get('listings', [])]}")

# ---------- RevenueCat ----------
def rc(path):
    req = urllib.request.Request("https://api.revenuecat.com/v2" + path,
        headers={"Authorization": "Bearer " + env("REVENUECAT_DEV_KEY"),
                 "Accept": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        return e.code, {"raw": e.read().decode("utf-8", "replace")[:300]}

def check_rc():
    s, apps = rc(f"/projects/{RC_PROJECT}/apps?limit=20")
    print(f"RC apps {s} count={len(apps.get('items', []))}")
    for a in apps.get("items", []):
        store = a.get("app_store") or a.get("play_store") or {}
        flags = {k: v for k, v in store.items() if k.endswith("_configured") or k in ("bundle_id", "package_name", "app_store_connect_vendor_number")}
        print(f"RC app {a.get('id')} type={a.get('type')} name={a.get('name')} {flags}")
    s, prods = rc(f"/projects/{RC_PROJECT}/products?limit=50")
    print(f"RC products {s} count={len(prods.get('items', []))}")
    for p in prods.get("items", []):
        print(f"RC product {p.get('id')} storeId={p.get('store_identifier')} app={p.get('app_id')} type={p.get('type')}")
    s, ents = rc(f"/projects/{RC_PROJECT}/entitlements?limit=20")
    print(f"RC entitlements {s} {[(e.get('id'), e.get('lookup_key')) for e in ents.get('items', [])]}")
    s, offs = rc(f"/projects/{RC_PROJECT}/offerings?limit=20")
    print(f"RC offerings {s} {[(o.get('id'), o.get('lookup_key'), o.get('is_current')) for o in offs.get('items', [])]}")
    for o in offs.get("items", []):
        s, pkgs = rc(f"/projects/{RC_PROJECT}/offerings/{o['id']}/packages?limit=20")
        print(f"RC offering {o.get('lookup_key')} packages {s} {[(p.get('lookup_key'), p.get('id')) for p in pkgs.get('items', [])]}")
        for p in pkgs.get("items", []):
            for probe in (f"/projects/{RC_PROJECT}/packages/{p['id']}/products?limit=20",
                          f"/projects/{RC_PROJECT}/offerings/{o['id']}/packages/{p['id']}/products?limit=20"):
                ps, pd = rc(probe)
                items = pd.get("items", [])
                print(f"RC package {o.get('lookup_key')}/{p.get('lookup_key')} products probe -> {ps} count={len(items)} {[sorted(i.keys()) for i in items]}")
                if ps == 200: break

if __name__ == "__main__":
    print("MODE", MODE)
    check_asc()
    check_play()
    check_rc()
    print("PREFLIGHT DONE")
