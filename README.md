# POCNewApp

POC for APPS-1215: the redesigned iOS app as a Swift package (`NewExperience`), embedded in the
current app and switched by a flag.

- iOS 18, Swift 6 with strict concurrency, MainActor by default.
- The host app (iOS 16) doesn't import it. It embeds the dynamic framework without linking it and
  loads it at runtime, behind one `if #available(iOS 18, *)`, through `NewExperienceEntry`.
