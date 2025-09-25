import UIKit
import Flutter
import GoogleMaps
import background_location_tracker

func registerPlugins(registry: FlutterPluginRegistry) {
    GeneratedPluginRegistrant.register(with: registry)
}

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // TODO: Add your Google Maps API key
    GMSServices.provideAPIKey("AIzaSyAGV9Bur6lXBk-TxTu0l2nohAhL9Phe-rc")
     BackgroundLocationTrackerPlugin.setPluginRegistrantCallback { registry in
                GeneratedPluginRegistrant.register(with: registry)
            }
    GeneratedPluginRegistrant.register(with: self)
    return super
          .application(application,
                       didFinishLaunchingWithOptions: launchOptions)
  }
}