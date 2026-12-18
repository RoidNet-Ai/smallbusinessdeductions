#!/usr/bin/env python3
"""Live App Store Connect check of this app's four products.

Reads (never prints secrets): subscription groups and subscriptions,
in-app purchases, and for each product its state, price rows,
localizations, territory availability and whether an App Review
screenshot exists. Summary only, so the log is safe to read back.
"""
import json
import os
import time
import urllib.error
import urllib.request

import jwt  # PyJWT, installed by the workflow

APP_ID = os.environ.get("ASC_APP_ID", "6848825555")
BASE = "https://api.appstoreconnect.apple.com"


def token():
    key = os.environ["ASC_KEY_P8"].strip()
    if "\\n" in key:
        key = key.replace("\\n", "\n")
    if "BEGIN" not in key:
        body = "".join(key.split())
        wrapped = "\n".join(body[i:i + 64] for i in range(0, len(body), 64))
        key = f"-----BEGIN PRIVATE KEY-----\n{wrapped}\n-----END PRIVATE KEY-----\n"
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["ASC_ISSUER_ID"], "iat": now, "exp": now + 900,
         "aud": "appstoreconnect-v1"},
        key, algorithm="ES256",
        headers={"kid": os.environ["ASC_KEY_ID"], "typ": "JWT"},
    )


TOKEN = token()


def call(path):
    req = urllib.request.Request(
        BASE + path,
        headers={"Authorization": "Bearer " + TOKEN,
                 "Accept": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.status, json.loads(resp.read().decode() or "{}")
    except urllib.error.HTTPError as exc:
        raw = exc.read().decode("utf-8", "replace")
        try:
            detail = json.loads(raw).get("errors", [{}])[0]
            return exc.code, {"error": detail.get("code"),
                              "detail": detail.get("detail")}
        except Exception:
            return exc.code, {"error": raw[:200]}


def summarize(kind, item):
    attrs = item.get("attributes", {})
    pid = item["id"]
    product_id = attrs.get("productId")
    state = attrs.get("state")
    if kind == "subscription":
        s_prices, prices = call(
            f"/v1/subscriptions/{pid}/prices?limit=200"
            "&include=subscriptionPricePoint")
        s_loc, loc = call(f"/v1/subscriptions/{pid}/subscriptionLocalizations?limit=50")
        s_av, av = call(f"/v1/subscriptions/{pid}/subscriptionAvailability?include=availableTerritories&limit[availableTerritories]=200")
        s_shot, shot = call(f"/v1/subscriptions/{pid}/appStoreReviewScreenshot")
        territories = []
        if s_av == 200:
            rel = (av.get("data", {}).get("relationships", {})
                   .get("availableTerritories", {}).get("data", []))
            territories = rel or av.get("included", [])
        price_rows = prices.get("data", []) if s_prices == 200 else []
        included = {i["id"]: i for i in prices.get("included", [])} \
            if s_prices == 200 else {}
        price_values = []
        for row in price_rows:
            point = (row.get("relationships", {})
                     .get("subscriptionPricePoint", {}).get("data", {}))
            point_attrs = included.get(point.get("id"), {}).get("attributes", {})
            price_values.append({
                "territory": row.get("attributes", {}).get("territory"),
                "customerPrice": point_attrs.get("customerPrice"),
                "startDate": row.get("attributes", {}).get("startDate"),
            })
        print(json.dumps({
            "kind": kind, "id": pid, "productId": product_id, "state": state,
            "subscriptionPeriod": attrs.get("subscriptionPeriod"),
            "prices_status": s_prices, "price_rows": len(price_rows),
            "usa_price": [p for p in price_values if p["territory"] == "USA"],
            "price_values": price_values,
            "availability_attrs": av.get("data", {}).get("attributes") if s_av == 200 else av,
            "availability_rels": list(av.get("data", {}).get("relationships", {}).keys()) if s_av == 200 else [],
            "localization_detail": [
                {"locale": l.get("attributes", {}).get("locale"),
                 "name": bool(l.get("attributes", {}).get("name")),
                 "description": bool(l.get("attributes", {}).get("description"))}
                for l in loc.get("data", [])] if s_loc == 200 else s_loc,
            "localizations": [l.get("attributes", {}).get("locale")
                              for l in loc.get("data", [])] if s_loc == 200 else s_loc,
            "availability_status": s_av,
            "available_territories": len(territories),
            "review_screenshot_status": s_shot,
            "review_screenshot": bool(shot.get("data")) if s_shot == 200 else False,
        }, ensure_ascii=False))
    else:
        s_price, price = call(
            f"/v2/inAppPurchases/{pid}/iapPriceSchedule"
            "?include=manualPrices,automaticPrices")
        s_loc, loc = call(f"/v2/inAppPurchases/{pid}/inAppPurchaseLocalizations?limit=50")
        s_av, av = call(f"/v2/inAppPurchases/{pid}/inAppPurchaseAvailability?include=availableTerritories&limit[availableTerritories]=200")
        s_shot, shot = call(f"/v2/inAppPurchases/{pid}/appStoreReviewScreenshot")
        territories = []
        if s_av == 200:
            territories = (av.get("data", {}).get("relationships", {})
                           .get("availableTerritories", {}).get("data", [])
                           or av.get("included", []))
        print(json.dumps({
            "kind": kind, "id": pid, "productId": product_id, "state": state,
            "inAppPurchaseType": attrs.get("inAppPurchaseType"),
            "price_schedule_status": s_price,
            "price_included": len(price.get("included", [])) if s_price == 200 else price,
            "availability_attrs": av.get("data", {}).get("attributes") if s_av == 200 else av,
            "availability_rels": list(av.get("data", {}).get("relationships", {}).keys()) if s_av == 200 else [],
            "localization_detail": [
                {"locale": l.get("attributes", {}).get("locale"),
                 "name": bool(l.get("attributes", {}).get("name")),
                 "description": bool(l.get("attributes", {}).get("description"))}
                for l in loc.get("data", [])] if s_loc == 200 else s_loc,
            "localizations": [l.get("attributes", {}).get("locale")
                              for l in loc.get("data", [])] if s_loc == 200 else s_loc,
            "availability_status": s_av,
            "available_territories": len(territories),
            "review_screenshot_status": s_shot,
            "review_screenshot": bool(shot.get("data")) if s_shot == 200 else False,
        }, ensure_ascii=False))


def main():
    status, app = call(f"/v1/apps/{APP_ID}")
    print("app", status, app.get("data", {}).get("attributes", {}).get("bundleId"),
          app.get("data", {}).get("attributes", {}).get("name"))
    status, groups = call(
        f"/v1/apps/{APP_ID}/subscriptionGroups?include=subscriptions&limit=50")
    print("subscriptionGroups", status)
    for group in groups.get("data", []):
        print("group", group["id"],
              group.get("attributes", {}).get("referenceName"))
    for item in groups.get("included", []):
        if item.get("type") == "subscriptions":
            summarize("subscription", item)
    status, iaps = call(f"/v1/apps/{APP_ID}/inAppPurchasesV2?limit=200")
    print("inAppPurchasesV2", status, len(iaps.get("data", [])))
    for item in iaps.get("data", []):
        summarize("iap", item)


if __name__ == "__main__":
    main()
