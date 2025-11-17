import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
      _ application: UIApplication,
      didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
      let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
      let applePencilChannel = FlutterMethodChannel(name: "com.example.pencil_writer/applePencil",
                                                    binaryMessenger: controller.binaryMessenger)
      
      applePencilChannel.setMethodCallHandler { (call, result) in
        if call.method == "getPencilData" {
          self.getApplePencilData(result: result)
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    func getApplePencilData(result: @escaping FlutterResult) {
      // Detect Apple Pencil input and return its data
      if let window = UIApplication.shared.keyWindow {
        let touch = window.touches(for: window).first
        if touch?.type == .pencil {
          let pencilData: [String: Any] = [
            "x": touch?.location(in: window).x ?? 0,
            "y": touch?.location(in: window).y ?? 0,
            "pressure": touch?.force ?? 0,
            "altitude": touch?.altitudeAngle ?? 0,
            "azimuth": touch?.azimuthAngle(in: window) ?? 0,
            "phase": touch?.phase.rawValue ?? 0,
            "timestamp": Int(Date().timeIntervalSince1970 * 1000) // Milliseconds
          ]
          result(pencilData)
        } else {
          result(FlutterError(code: "UNAVAILABLE", message: "Apple Pencil not detected", details: nil))
        }
      }
    }
}
