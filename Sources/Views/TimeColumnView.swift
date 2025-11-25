import SwiftUI

struct TimeColumnView: View {
    let location: TimeZoneLocation
    let date: Date
    @ObservedObject var viewModel: ZoneSyncViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Header
            VStack(alignment: .leading, spacing: 4) {
                Text(location.name)
                    .font(.headline)
                Text(location.timezone)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.bottom, 8)
            
            // Time grid (24 hours)
            VStack(spacing: 2) {
                ForEach(0..<24, id: \.self) { hour in
                    let isWorkHour = hour >= location.workHourStart && hour < location.workHourEnd
                    
                    HStack {
                        Text(String(format: "%02d:00", hour))
                            .font(.caption2)
                            .frame(width: 40)
                        
                        RoundedRectangle(cornerRadius: 4)
                            .fill(isWorkHour ? Color.blue.opacity(0.3) : Color.gray.opacity(0.1))
                            .frame(height: 24)
                    }
                }
            }
            
            // DST warning
            if viewModel.hasDSTWarning(location) {
                Label("DST change this week", systemImage: "exclamationmark.triangle.fill")
                    .font(.caption)
                    .foregroundColor(.orange)
            }
        }
        .frame(width: 150)
        .padding()
        .background(Color(.controlBackgroundColor))
        .cornerRadius(8)
    }
}
