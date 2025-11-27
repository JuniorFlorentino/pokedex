import FirebaseAnalytics
import FirebaseCore
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    FirebaseApp.configure()

    let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
    let methodChannel = FlutterMethodChannel(
      name: "analytics_channel", binaryMessenger: controller.binaryMessenger)

    methodChannel.setMethodCallHandler {
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      switch call.method {
      case "logEvent":
        guard let args = call.arguments as? [String: Any],
          let name = args["name"] as? String
        else {
          result(
            FlutterError(code: "INVALID_ARGUMENTS", message: "Event name is required", details: nil)
          )
          return
        }

        let params = args["params"] as? [String: Any]
        Analytics.logEvent(name, parameters: params)

        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
