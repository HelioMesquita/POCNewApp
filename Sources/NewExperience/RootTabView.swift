import SwiftUI

/// POC shell: a tab bar with four tabs. Only the first one has content.

struct RootTabView: View {
  var body: some View {
    TabView {
      Tab("Home", systemImage: "house") {
        FeedPlaceholderView()
      }
      Tab("Watch", systemImage: "play.rectangle") {
        PlaceholderView(title: "Watch")
      }
      Tab("Weather", systemImage: "cloud.sun") {
        PlaceholderView(title: "Weather")
      }
      Tab("Settings", systemImage: "gearshape") {
        PlaceholderView(title: "Settings")
      }
    }
  }
}


struct FeedPlaceholderView: View {
  var body: some View {
    NavigationStack {
      Text("Hello, this is the new feed in SwiftUI")
        .font(.title2)
        .multilineTextAlignment(.center)
        .padding()
        .navigationTitle("Home")
    }
  }
}


struct PlaceholderView: View {
  let title: String

  var body: some View {
    NavigationStack {
      Text(title)
        .foregroundStyle(.secondary)
        .navigationTitle(title)
    }
  }
}


#Preview {
  RootTabView()
}
