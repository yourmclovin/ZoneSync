import SwiftUI
import SwiftData

struct ContentView: View {
    @StateObject private var viewModel: ZoneSyncViewModel
    @State private var showAddLocation = false
    @State private var selectedDate = Date()
    
    init(modelContext: ModelContext) {
        _viewModel = StateObject(wrappedValue: ZoneSyncViewModel(modelContext: modelContext))
    }
    
    var body: some View {
        NavigationSplitView {
            LocationListView(viewModel: viewModel)
        } detail: {
            if viewModel.locations.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "globe")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)
                    Text("No Locations")
                        .font(.headline)
                    Text("Add your first timezone to get started")
                        .foregroundColor(.secondary)
                    Button("Add Location") {
                        showAddLocation = true
                    }
                    .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                TimeGridView(viewModel: viewModel, selectedDate: $selectedDate)
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: { showAddLocation = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddLocation) {
            AddLocationSheet(viewModel: viewModel, isPresented: $showAddLocation)
        }
    }
}
