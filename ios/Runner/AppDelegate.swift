import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let deviceInfoChannel = FlutterMethodChannel(name: "device_info",
                                                binaryMessenger: controller.binaryMessenger)
    
    deviceInfoChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      switch call.method {
      case "getDeviceInfo":
        self.getDeviceInfo(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    })
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  private func getDeviceInfo(result: FlutterResult) {
    UIDevice.current.isBatteryMonitoringEnabled = true
    
    let deviceModel = UIDevice.current.model
    let systemName = UIDevice.current.systemName
    let systemVersion = UIDevice.current.systemVersion
    let osVersion = "\(systemName) \(systemVersion)"
    let batteryLevel = Int(UIDevice.current.batteryLevel * 100)
    let platform = "iOS"
    
    let deviceInfo: [String: Any] = [
      "deviceModel": deviceModel,
      "osVersion": osVersion,
      "batteryLevel": batteryLevel,
      "platform": platform
    ]
    
    result(deviceInfo)
  }
}
