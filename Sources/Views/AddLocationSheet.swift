import SwiftUI

struct AddLocationSheet: View {
    @ObservedObject var viewModel: ZoneSyncViewModel
    @Binding var isPresented: Bool
    @State private var selectedTimezone = "America/New_York"
    @State private var locationName = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Location Name", text: $locationName)
                
                Picker("Timezone", selection: $selectedTimezone) {
                    ForEach(TimeZone.knownTimeZoneIdentifiers, id: \.self) { tz in
                        Text(tz).tag(tz)
                    }
                }
            }
            .navigationTitle("Add Location")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { isPresented = false }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        Task {
                            await viewModel.addLocation(name: locationName, timezone: selectedTimezone)
                            isPresented = false
                        }
                    }
                    .disabled(locationName.isEmpty)
                }
            }
        }
    }
}
