#!/usr/bin/env python3
"""Attach the processed build to the editable ASC version, keep
releaseType AFTER_APPROVAL, and (only with SUBMIT=true) create one combined
review submission: version + subscription group products + IAPs.
Default is prepare-only: no submission is created or sent.
Env: BUILD_NUMBER (CFBundleVersion to attach), SUBMIT true|false.
"""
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
def asc(method, path, body=None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request("https://api.appstoreconnect.apple.com" + path,
        data=data, method=method,
        headers={"Authorization": "Bearer " + mint(), "Accept": "application/json",
                 "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", "replace")
        try:
            errs = json.loads(raw).get("errors", [{}])
            return e.code, {"errors": errs}
        except Exception:
            return e.code, {"error": raw[:300]}
s, vers = asc("GET", f"/v1/apps/{APP_ID}/appStoreVersions?limit=10")
version = None
for v in vers.get("data", []):
    va = v.get("attributes", {})
    print("version", v["id"], va.get("versionString"), va.get("appStoreState"), va.get("releaseType"))
    if va.get("appStoreState") in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED", "METADATA_REJECTED"):
        version = v
assert version, "no editable version"
vid = version["id"]
want = env("BUILD_NUMBER")
build = None
deadline = time.time() + 1500
while True:
    s, builds = asc("GET", f"/v1/builds?filter[app]={APP_ID}&limit=20&sort=-uploadedDate")
    for b in builds.get("data", []):
        ba = b.get("attributes", {})
        print("build", b["id"], ba.get("version"), ba.get("processingState"), flush=True)
        if want and ba.get("version") == want and ba.get("processingState") == "VALID":
            build = b
    if build or not want or time.time() >= deadline:
        break
    print("waiting for build", want, "to become VALID", flush=True)
    time.sleep(30)
if want:
    assert build, f"build {want} not VALID after polling"
    s, r = asc("PATCH", f"/v1/appStoreVersions/{vid}/relationships/build",
               {"data": {"type": "builds", "id": build["id"]}})
    print("attach build", s, r if s >= 400 else build["id"])
    assert s < 400
    # Export compliance: no non-exempt encryption. Set on the build via
    # API (Info.plist carries ITSAppUsesNonExemptEncryption=false too);
    # without it Apple blocks review with ENTITY_ERROR.ATTRIBUTE.REQUIRED.
    s, r = asc("PATCH", f"/v1/builds/{build['id']}",
               {"data": {"type": "builds", "id": build["id"],
                         "attributes": {"usesNonExemptEncryption": False}}})
    print("usesNonExemptEncryption false", s, r if s >= 400 else "ok")
    # Idempotent: Apple 409s when the value is already set.
    assert s < 400 or "already set" in str(r), r
s, r = asc("PATCH", f"/v1/appStoreVersions/{vid}",
           {"data": {"type": "appStoreVersions", "id": vid,
                     "attributes": {"releaseType": "AFTER_APPROVAL"}}})
print("releaseType AFTER_APPROVAL", s, r if s >= 400 else "ok")
if env("SUBMIT") != "true":
    s, back = asc("GET", f"/v1/appStoreVersions/{vid}?include=build")
    print("version readback", back.get("data", {}).get("attributes"),
          "build", [(i["id"], i.get("attributes", {}).get("version"),
                     i.get("attributes", {}).get("processingState"))
                    for i in back.get("included", [])])
    print("PREPARE ONLY: no review submission created")
    raise SystemExit(0)
s, subs_list = asc("GET", f"/v1/apps/{APP_ID}/reviewSubmissions?limit=20")
sid = None
for x in subs_list.get("data", []):
    st = x.get("attributes", {}).get("state")
    print("existing submission", x["id"], st)
    if st in ("READY_FOR_REVIEW", "PREPARE_FOR_SUBMISSION"):
        s2, items = asc("GET", f"/v1/reviewSubmissions/{x['id']}/items?limit=50")
        print(" items", s2, len(items.get("data", [])))
        if items.get("data"):
            sid = x["id"]
if not sid:
    s, sub = asc("POST", "/v1/reviewSubmissions",
                 {"data": {"type": "reviewSubmissions", "attributes": {"platform": "IOS"},
                           "relationships": {"app": {"data": {"type": "apps", "id": APP_ID}}}}})
    print("create submission", s, sub.get("data", {}).get("id") or sub)
    assert s < 400
    sid = sub["data"]["id"]
print("using submission", sid)
def add_item(rel_type, rel_id):
    body = {"data": {"type": "reviewSubmissionItems",
                     "relationships": {"reviewSubmission": {"data": {"type": "reviewSubmissions", "id": sid}},
                                       rel_type: {"data": {"type": rel_type + "s" if rel_type != "appStoreVersion" else "appStoreVersions", "id": rel_id}}}}}
    s, r = asc("POST", "/v1/reviewSubmissionItems", body)
    print("add item", rel_type, rel_id, s, r if s >= 400 else "ok")
    return s
add_item("appStoreVersion", vid)
def version_id(path):
    s, d = asc("GET", path)
    print("versions", path, s, [(x["id"], x.get("attributes")) for x in d.get("data", [])],
          d if s >= 400 else "")
    return d["data"][0]["id"] if d.get("data") else None
s, groups = asc("GET", f"/v1/apps/{APP_ID}/subscriptionGroups?include=subscriptions&limit=50")
for g in groups.get("data", []):
    print("group", g["id"], g.get("attributes", {}).get("referenceName"))
    gv = version_id(f"/v1/subscriptionGroups/{g['id']}/versions?limit=10")
    if gv: add_item("subscriptionGroupVersion", gv)
for inc in groups.get("included", []):
    if inc.get("type") == "subscriptions":
        print("subscription", inc["id"], inc.get("attributes", {}).get("productId"), inc.get("attributes", {}).get("state"))
        sv = version_id(f"/v1/subscriptions/{inc['id']}/versions?limit=10")
        if sv: add_item("subscriptionVersion", sv)
s, iaps = asc("GET", f"/v1/apps/{APP_ID}/inAppPurchasesV2?limit=50")
for iap in iaps.get("data", []):
    print("iap", iap["id"], iap.get("attributes", {}).get("productId"), iap.get("attributes", {}).get("state"))
    iv = version_id(f"/v2/inAppPurchases/{iap['id']}/versions?limit=10")
    if iv: add_item("inAppPurchaseVersion", iv)
s, r = asc("PATCH", f"/v1/reviewSubmissions/{sid}",
           {"data": {"type": "reviewSubmissions", "id": sid,
                     "attributes": {"submitted": True}}})
print("submit", s, r if s >= 400 else "ok")
assert s < 400, r
import time as _t
for _ in range(20):
    s, back = asc("GET", f"/v1/reviewSubmissions/{sid}")
    state = back.get("data", {}).get("attributes", {}).get("state")
    print("submission state", state, flush=True)
    if state in ("WAITING_FOR_REVIEW", "IN_REVIEW", "COMPLETE"):
        break
    _t.sleep(15)
s, back = asc("GET", f"/v1/reviewSubmissions/{sid}")
print("readback", s, back.get("data", {}).get("attributes"))
s, back = asc("GET", f"/v1/appStoreVersions/{vid}")
print("version readback", back.get("data", {}).get("attributes"))
