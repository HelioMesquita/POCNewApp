import SwiftUI
import UIKit

/// Entry point of the new experience, and the only type the host app talks to.
///
/// It has an Objective-C name so the host can find it with `NSClassFromString` without
/// importing this module (the host targets iOS 16, this package iOS 18).
@objc(NewExperienceEntry)
public final class NewExperienceEntry: NSObject {

  /// A view controller with the new tab bar.
  @objc public static func makeRootViewController() -> UIViewController {
    let controller = UIHostingController(rootView: RootTabView())
    controller.modalPresentationStyle = .fullScreen
    return controller
  }
}
