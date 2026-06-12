import SwiftUI
import Playgrounds

@main struct FarolitoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

/// A simple index that links to every layout exploration for El Farolito.
/// Use the per-file Xcode Previews to compare designs side by side.
struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Layout A — Hero Header") { HeroMenuView() }
                NavigationLink("Layout B — Photo Grid") { GridMenuView() }
                NavigationLink("Layout C — Category Tabs") { CategoryMenuView() }
                NavigationLink("Layout D — Home Carousel") { HomeCarouselView() }
                NavigationLink("Layout E — Printed Menu") { PrintedMenuView() }
            }
            .navigationTitle("El Farolito")
        }
    }
}

#Preview("Layout Index") {
    ContentView()
}
