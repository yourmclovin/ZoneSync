import SwiftUI
import SwiftData

@main
struct ZoneSyncApp: App {
    let modelContainer: ModelContainer
    
    init() {
        do {
            modelContainer = try ModelContainer(
                for: TimeZoneLocation.self, LocationGroup.self,
                configurations: ModelConfiguration(isStoredInMemoryOnly: false)
            )
        } catch {
            fatalError("Could not initialize ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(modelContext: modelContainer.mainContext)
                .modelContainer(modelContainer)
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentMinSize(CGSize(width: 800, height: 600)))
    }
}
