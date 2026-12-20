import SwiftUI

@main
struct OurMMessengerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    private let startURL = URL(string: "https://our-m.work.gd/")!

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            WebView(url: startURL)
                .ignoresSafeArea()
        }
    }
}
