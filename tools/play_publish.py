#!/usr/bin/env python3
"""Upload a signed AAB to Play and set the track release via API.

Inputs via env: AAB_PATH, TRACK (internal|production),
RELEASE_STATUS (draft|completed), SEND_FOR_REVIEW (true|false).
Release notes come from fastlane changelogs (en-US, ar). The edit is
committed with changesNotSentForReview unless SEND_FOR_REVIEW=true.
Read-back of the track is printed after commit.
"""
import json, os, urllib.error, urllib.request
PACKAGE = "com.roidnet.smallbusinessdeductions"
def env(n): return (os.environ.get(n) or "").strip()
from google.oauth2 import service_account
import google.auth.transport.requests as gtr
creds = service_account.Credentials.from_service_account_info(
    json.loads(env("PLAY_SA_JSON")),
    scopes=["https://www.googleapis.com/auth/androidpublisher"])
creds.refresh(gtr.Request()); TOK = creds.token
BASE = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PACKAGE}"
UPLOAD = f"https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{PACKAGE}"
def call(method, url, body=None, raw=None, ctype="application/json"):
    data = raw if raw is not None else (json.dumps(body).encode() if body is not None else None)
    req = urllib.request.Request(url, data=data, method=method,
        headers={"Authorization": "Bearer " + TOK, "Content-Type": ctype, "Accept": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=600) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        rawb = e.read().decode("utf-8", "replace")
        try: return e.code, json.loads(rawb)
        except Exception: return e.code, {"raw": rawb[:600]}
s, edit = call("POST", BASE + "/edits", {}); assert s < 400, (s, edit)
eid = edit["id"]; print("edit", eid)
aab = env("AAB_PATH")
s, bundle = call("POST", f"{UPLOAD}/edits/{eid}/bundles?uploadType=media",
                 raw=open(aab, "rb").read(), ctype="application/octet-stream")
print("bundle upload", s, bundle.get("versionCode") or json.dumps(bundle)[:400])
assert s < 400
code = bundle["versionCode"]
notes = []
for lang, path in [("en-US", "fastlane/metadata/android/en-US/changelogs/default.txt"),
                   ("ar", "fastlane/metadata/android/ar/changelogs/default.txt")]:
    notes.append({"language": lang, "text": open(path, encoding="utf-8").read().strip()[:500]})
track = env("TRACK") or "internal"
status = env("RELEASE_STATUS") or "draft"
body = {"track": track, "releases": [{"status": status, "versionCodes": [str(code)],
        "releaseNotes": notes}]}
s, tr = call("PUT", f"{BASE}/edits/{eid}/tracks/{track}", body)
print("track put", s, json.dumps(tr)[:400]); assert s < 400
s, val = call("POST", f"{BASE}/edits/{eid}:validate", {})
print("validate", s, json.dumps(val)[:400] if s >= 400 else "ok")
send = env("SEND_FOR_REVIEW") == "true"
q = "" if send else "?changesNotSentForReview=true"
s, com = call("POST", f"{BASE}/edits/{eid}:commit{q}", {})
print("commit", s, "sentForReview" if send else "notSentForReview", json.dumps(com)[:400])
assert s < 400
s, edit2 = call("POST", BASE + "/edits", {}); eid2 = edit2["id"]
s, tracks = call("GET", f"{BASE}/edits/{eid2}/tracks/{track}")
print("readback", s, json.dumps(tracks)[:800])
call("DELETE", f"{BASE}/edits/{eid2}")
