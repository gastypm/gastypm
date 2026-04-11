import SwiftUI

@main
struct GlutenFreeMapApp: App {
    @State private var store = PlacesStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
