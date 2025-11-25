import SwiftUI

struct TimeGridView: View {
    @ObservedObject var viewModel: ZoneSyncViewModel
    @Binding var selectedDate: Date
    
    var body: some View {
        VStack(spacing: 0) {
            // Date picker
            HStack {
                Button(action: { selectedDate = Calendar.current.date(byAdding: .day, value: -1, to: selectedDate) ?? selectedDate }) {
                    Image(systemName: "chevron.left")
                }
                Spacer()
                DatePicker("", selection: $selectedDate, displayedComponents: .date)
                    .labelsHidden()
                Spacer()
                Button(action: { selectedDate = Calendar.current.date(byAdding: .day, value: 1, to: selectedDate) ?? selectedDate }) {
                    Image(systemName: "chevron.right")
                }
            }
            .padding()
            
            Divider()
            
            // Time grid
            ScrollView(.horizontal, showsIndicators: true) {
                HStack(alignment: .top, spacing: 1) {
                    ForEach(viewModel.locations) { location in
                        TimeColumnView(
                            location: location,
                            date: selectedDate,
                            viewModel: viewModel
                        )
                    }
                }
                .padding()
            }
        }
    }
}
