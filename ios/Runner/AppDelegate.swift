import Flutter
import UserNotifications
import GoogleMobileAds
import UIKit
import google_mobile_ads

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {

  private static let nativeAdFactory = ListTileNativeAdFactory()

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    FLTGoogleMobileAdsPlugin.registerNativeAdFactory(
      engineBridge.pluginRegistry,
      factoryId: "listTile",
      nativeAdFactory: AppDelegate.nativeAdFactory)
    registerReminders(engineBridge)
  }

  /// Optional local quarterly-payment reminders. No account, no server:
  /// UNUserNotificationCenter shows them on this phone only.
  private func registerReminders(_ engineBridge: FlutterImplicitEngineBridge) {
    guard let registrar = engineBridge.pluginRegistry.registrar(
      forPlugin: "QuarterlyReminders") else { return }
    let channel = FlutterMethodChannel(
      name: "com.roidnet.smallbusinessdeductions/reminders",
      binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      let center = UNUserNotificationCenter.current()
      switch call.method {
      case "requestPermission":
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
          DispatchQueue.main.async { result(granted) }
        }
      case "schedule":
        let args = call.arguments as? [String: Any]
        let items = args?["items"] as? [[String: Any]] ?? []
        center.getPendingNotificationRequests { pending in
          let old = pending.map { $0.identifier }
            .filter { $0.hasPrefix("quarterly-") }
          center.removePendingNotificationRequests(withIdentifiers: old)
          for item in items {
            guard let id = (item["id"] as? NSNumber)?.intValue,
                  let whenMs = (item["when"] as? NSNumber)?.doubleValue
            else { continue }
            let content = UNMutableNotificationContent()
            content.title = item["title"] as? String ?? ""
            content.body = item["body"] as? String ?? ""
            content.sound = .default
            let date = Date(timeIntervalSince1970: whenMs / 1000)
            let parts = Calendar.current.dateComponents(
              [.year, .month, .day, .hour, .minute], from: date)
            let trigger = UNCalendarNotificationTrigger(
              dateMatching: parts, repeats: false)
            center.add(UNNotificationRequest(
              identifier: "quarterly-\(id)", content: content,
              trigger: trigger))
          }
          DispatchQueue.main.async { result(nil) }
        }
      case "cancelAll":
        center.getPendingNotificationRequests { pending in
          let old = pending.map { $0.identifier }
            .filter { $0.hasPrefix("quarterly-") }
          center.removePendingNotificationRequests(withIdentifiers: old)
          DispatchQueue.main.async { result(nil) }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}


/// The app's own native-ad factory (id "listTile"). The main image/video
/// asset renders in a real MediaView bound to the ad's mediaContent, as
/// Google requires; the layout carries a visible "Ad" badge.
class ListTileNativeAdFactory: NSObject, FLTNativeAdFactory {
  func createNativeAd(
    _ nativeAd: NativeAd,
    customOptions: [AnyHashable: Any]? = nil
  ) -> NativeAdView? {
    let adView = NativeAdView()
    adView.translatesAutoresizingMaskIntoConstraints = false

    let badge = UILabel()
    badge.text = "Ad"
    badge.font = .boldSystemFont(ofSize: 12)
    badge.backgroundColor = UIColor(red: 0.98, green: 0.67, blue: 0.0, alpha: 1)
    badge.textColor = .black
    badge.textAlignment = .center

    let iconView = UIImageView()
    iconView.contentMode = .scaleAspectFit
    adView.iconView = iconView
    iconView.image = nativeAd.icon?.image
    iconView.isHidden = nativeAd.icon == nil

    let headline = UILabel()
    headline.font = .boldSystemFont(ofSize: 16)
    headline.numberOfLines = 2
    adView.headlineView = headline
    headline.text = nativeAd.headline

    let advertiser = UILabel()
    advertiser.font = .systemFont(ofSize: 12)
    adView.advertiserView = advertiser
    advertiser.text = nativeAd.advertiser
    advertiser.isHidden = nativeAd.advertiser == nil

    let mediaView = MediaView()
    adView.mediaView = mediaView
    mediaView.mediaContent = nativeAd.mediaContent

    let body = UILabel()
    body.font = .systemFont(ofSize: 14)
    body.numberOfLines = 2
    adView.bodyView = body
    body.text = nativeAd.body
    body.isHidden = nativeAd.body == nil

    let cta = UIButton(type: .system)
    adView.callToActionView = cta
    cta.setTitle(nativeAd.callToAction, for: .normal)
    cta.isHidden = nativeAd.callToAction == nil
    cta.isUserInteractionEnabled = false

    let header = UIStackView(arrangedSubviews: [badge, iconView, headline])
    header.axis = .horizontal
    header.spacing = 10
    header.alignment = .center

    let stack = UIStackView(arrangedSubviews: [header, advertiser, mediaView, body, cta])
    stack.axis = .vertical
    stack.spacing = 8
    stack.translatesAutoresizingMaskIntoConstraints = false
    adView.addSubview(stack)
    NSLayoutConstraint.activate([
      stack.leadingAnchor.constraint(equalTo: adView.leadingAnchor, constant: 12),
      stack.trailingAnchor.constraint(equalTo: adView.trailingAnchor, constant: -12),
      stack.topAnchor.constraint(equalTo: adView.topAnchor, constant: 12),
      stack.bottomAnchor.constraint(equalTo: adView.bottomAnchor, constant: -12),
      iconView.widthAnchor.constraint(equalToConstant: 40),
      iconView.heightAnchor.constraint(equalToConstant: 40),
      mediaView.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),
    ])

    adView.nativeAd = nativeAd
    return adView
  }
}
