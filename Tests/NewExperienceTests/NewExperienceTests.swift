import SwiftUI
import Testing
import UIKit

@testable import NewExperience

@Suite
struct NewExperienceTests {
  @Test("the entry point builds the root view controller")
  func makeRootViewController_returnsController() {
    #expect(NewExperienceEntry.makeRootViewController() is UIHostingController<RootTabView>)
  }
}
