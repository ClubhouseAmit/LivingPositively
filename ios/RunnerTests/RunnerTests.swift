import Flutter
import UIKit
import UserNotifications
import XCTest

class RunnerTests: XCTestCase {

  @MainActor
  func testLaunchConnectsFlutterSceneAndRegistersPlugins() async throws {
    // Allow UIKit to finish connecting the scene and Dart to draw its first frame.
    let deadline = Date().addingTimeInterval(30)
    while flutterController?.isDisplayingFlutterUI != true && Date() < deadline {
      try await Task.sleep(nanoseconds: 100_000_000)
    }
    let controller = try XCTUnwrap(flutterController, "Missing Flutter scene or storyboard root")
    XCTAssertTrue(controller.isDisplayingFlutterUI, "Flutter never rendered a frame")
    XCTAssertNotNil(UNUserNotificationCenter.current().delegate)
    for key in [
      "FLTFirebaseCorePlugin", "FLTFirebaseAuthPlugin", "FLTFirebaseMessagingPlugin",
      "FlutterLocalNotificationsPlugin", "GoogleSignInPlugin", "URLLauncherPlugin",
    ] {
      XCTAssertTrue(controller.engine.hasPlugin(key), "Missing plugin: \(key)")
    }
  }

  @MainActor
  private var flutterController: FlutterViewController? {
    UIApplication.shared.connectedScenes
      .compactMap { $0.delegate as? FlutterSceneDelegate }
      .compactMap { $0.window?.rootViewController as? FlutterViewController }
      .first
  }
}
