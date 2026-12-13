import Flutter
import UIKit
import UserNotifications
import XCTest
@testable import Runner

class RunnerTests: XCTestCase {

  @MainActor
  private func launchedController() async throws -> FlutterViewController {
    // Allow UIKit to finish connecting the scene and Dart to draw its first frame.
    let deadline = Date().addingTimeInterval(30)
    while flutterController?.isDisplayingFlutterUI != true && Date() < deadline {
      try await Task.sleep(nanoseconds: 100_000_000)
    }
    let controller = try XCTUnwrap(flutterController, "Missing Flutter scene or storyboard root")
    XCTAssertTrue(controller.isDisplayingFlutterUI, "Flutter never rendered a frame")
    return controller
  }

  @MainActor
  func testLaunchConnectsFlutterSceneAndRegistersPlugins() async throws {
    let controller = try await launchedController()
    XCTAssertNotNil(UNUserNotificationCenter.current().delegate)
    for key in [
      "FLTFirebaseCorePlugin", "FLTFirebaseAuthPlugin", "FLTFirebaseMessagingPlugin",
      "FlutterLocalNotificationsPlugin", "GoogleSignInPlugin", "URLLauncherPlugin",
    ] {
      XCTAssertTrue(controller.engine.hasPlugin(key), "Missing plugin: \(key)")
    }
  }

  @MainActor
  func testSmsPresenterAfterPromptDismissal() async throws {
    let controller = try await launchedController()
    let app = try XCTUnwrap(UIApplication.shared.delegate as? AppDelegate)
    let prompt = UIAlertController(title: "Location", message: nil, preferredStyle: .alert)
    let shown = expectation(description: "Present a modal prompt")
    controller.present(prompt, animated: false) { shown.fulfill() }
    await fulfillment(of: [shown], timeout: 5)
    let dismissed = expectation(description: "Dismiss the prompt")
    prompt.dismiss(animated: false) { dismissed.fulfill() }
    await fulfillment(of: [dismissed], timeout: 5)

    let sheet = UIViewController()
    sheet.modalPresentationStyle = .pageSheet
    let presented = expectation(description: "Present on the foreground Flutter window")
    XCTAssertTrue(app.presentSmsSheet(sheet) { presented.fulfill() })
    await fulfillment(of: [presented], timeout: 5)
    XCTAssertTrue(controller.presentedViewController === sheet)
    XCTAssertTrue(sheet.view.window?.windowScene === controller.view.window?.windowScene)
    sheet.dismiss(animated: false)
  }

  @MainActor
  private var flutterController: FlutterViewController? {
    UIApplication.shared.connectedScenes
      .compactMap { $0.delegate as? FlutterSceneDelegate }
      .compactMap { $0.window?.rootViewController as? FlutterViewController }
      .first
  }
}
