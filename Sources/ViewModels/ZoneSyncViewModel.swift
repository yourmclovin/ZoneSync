import SwiftUI
import SwiftData

@MainActor
final class ZoneSyncViewModel: ObservableObject {
    @Published var locations: [TimeZoneLocation] = []
    @Published var groups: [LocationGroup] = []
    @Published var selectedDate: Date = .now
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let modelContext: ModelContext
    private let timeZoneService: TimeZoneService
    private let dstService: DSTService
    
    init(
        modelContext: ModelContext,
        timeZoneService: TimeZoneService = .shared,
        dstService: DSTService = .shared
    ) {
        self.modelContext = modelContext
        self.timeZoneService = timeZoneService
        self.dstService = dstService
        Task { await fetchLocations() }
    }
    
    // MARK: - Fetch
    func fetchLocations() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let descriptor = FetchDescriptor<TimeZoneLocation>(
                sortBy: [SortDescriptor(\.order)]
            )
            locations = try modelContext.fetch(descriptor)
        } catch {
            errorMessage = "Failed to load locations: \(error.localizedDescription)"
        }
    }
    
    // MARK: - Add/Remove
    func addLocation(name: String, timezone: String) async {
        let location = TimeZoneLocation(
            name: name,
            timezone: timezone,
            order: locations.count
        )
        modelContext.insert(location)
        await save()
        await fetchLocations()
    }
    
    func removeLocation(_ location: TimeZoneLocation) async {
        modelContext.delete(location)
        await save()
        await fetchLocations()
    }
    
    func reorderLocations(_ locations: [TimeZoneLocation]) async {
        for (index, location) in locations.enumerated() {
            location.order = index
        }
        await save()
    }
    
    // MARK: - Time Calculations
    func timeForLocation(_ location: TimeZoneLocation, date: Date = .now) -> Date {
        guard let tz = location.timeZone else { return date }
        var calendar = Calendar.current
        calendar.timeZone = tz
        return date
    }
    
    func isWorkHours(_ location: TimeZoneLocation, date: Date = .now) -> Bool {
        let time = timeForLocation(location, date: date)
        let hour = Calendar.current.component(.hour, from: time)
        return hour >= location.workHourStart && hour < location.workHourEnd
    }
    
    func hasDSTWarning(_ location: TimeZoneLocation) -> Bool {
        dstService.hasDSTChangeInWeek(timezone: location.timezone)
    }
    
    // MARK: - Private
    private func save() async {
        do {
            try modelContext.save()
        } catch {
            errorMessage = "Failed to save: \(error.localizedDescription)"
        }
    }
}
