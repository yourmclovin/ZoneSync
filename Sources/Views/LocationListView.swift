import SwiftUI

struct LocationListView: View {
    @ObservedObject var viewModel: ZoneSyncViewModel
    @State private var editingLocation: TimeZoneLocation?
    
    var body: some View {
        List(selection: .constant(nil)) {
            ForEach(viewModel.locations) { location in
                HStack {
                    VStack(alignment: .leading) {
                        Text(location.name)
                            .font(.headline)
                        Text(location.timezone)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    if location.isHome {
                        Image(systemName: "house.fill")
                            .foregroundColor(.blue)
                    }
                }
                .contextMenu {
                    Button("Edit") { editingLocation = location }
                    Button("Remove", role: .destructive) {
                        Task { await viewModel.removeLocation(location) }
                    }
                }
            }
            .onMove { indices, newOffset in
                var reordered = viewModel.locations
                reordered.move(fromOffsets: indices, toOffset: newOffset)
                Task { await viewModel.reorderLocations(reordered) }
            }
        }
        .listStyle(.sidebar)
    }
}
