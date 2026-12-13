import UIKit
import Flutter
import MessageUI

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate,
  MFMessageComposeViewControllerDelegate {
  private let smsComposeChannelName = "com.matzilon.mezilon/sms_compose"
  private var activeMessageComposer: MFMessageComposeViewController?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // A notification tap can launch the app before the scene registers plugins.
    FLTFirebaseMessagingPlugin.configureNotificationCenterDelegate()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let smsComposeChannel = FlutterMethodChannel(
      name: smsComposeChannelName,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    smsComposeChannel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "composeSms" else {
        result(FlutterMethodNotImplemented)
        return
      }

      guard let self = self else {
        result(false)
        return
      }
      self.composeSms(call, result: result)
    }
  }

  private func composeSms(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard
      let arguments = call.arguments as? [String: Any],
      let number = arguments["number"] as? String,
      let body = arguments["body"] as? String,
      !number.isEmpty
    else {
      result(false)
      return
    }
    guard MFMessageComposeViewController.canSendText() else {
      NSLog("SMS unavailable on this device")
      result(false)
      return
    }

    DispatchQueue.main.async { [weak self] in
      guard let self = self, self.activeMessageComposer == nil else {
        NSLog("SMS composer already active or application unavailable")
        result(false)
        return
      }

      let composer = MFMessageComposeViewController()
      composer.recipients = [number]
      composer.body = body
      composer.messageComposeDelegate = self
      self.activeMessageComposer = composer

      let presenting = self.presentSmsSheet(composer) { [weak self, weak composer] in
        guard
          let self = self,
          let composer = composer,
          self.activeMessageComposer === composer
        else {
          return
        }
        result(true)
      }
      if !presenting {
        self.activeMessageComposer = nil
        NSLog("No visible SMS presenter available")
        result(false)
      }
    }
  }

  // MessageUI is unavailable on Simulator. Exercise the same UIKit presentation
  // with a plain sheet in the hosted launch test.
  func presentSmsSheet(_ sheet: UIViewController, completion: @escaping () -> Void) -> Bool {
    guard let presenter = presentationViewController(),
      presenter.viewIfLoaded?.window != nil,
      !presenter.isBeingDismissed,
      !presenter.isBeingPresented else {
      return false
    }
    presenter.present(sheet, animated: true, completion: completion)
    return true
  }

  private func presentationViewController() -> UIViewController? {
    // The Flutter window can temporarily lose key status to a system alert.
    let scenes = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .filter { $0.delegate is FlutterSceneDelegate }
    let scene = scenes.first { $0.activationState == .foregroundActive }
      ?? scenes.first { $0.activationState == .foregroundInactive }
    guard let delegate = scene?.delegate as? FlutterSceneDelegate,
      let window = delegate.window, !window.isHidden,
      var presenter = window.rootViewController else {
      return nil
    }

    while let presentedViewController = presenter.presentedViewController {
      // UIKit can reject a second presentation without calling its completion.
      guard !presentedViewController.isBeingDismissed else { return nil }
      presenter = presentedViewController
    }
    return presenter
  }

  func messageComposeViewController(
    _ controller: MFMessageComposeViewController,
    didFinishWith _: MessageComposeResult
  ) {
    controller.dismiss(animated: true) { [weak self] in
      self?.activeMessageComposer = nil
    }
  }
}
