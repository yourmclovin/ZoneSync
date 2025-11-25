import XCTest
import SwiftData
@testable import ZoneSync

@MainActor
final class ZoneSyncViewModelTests: XCTestCase {
    var viewModel: ZoneSyncViewModel!
    var modelContext: ModelContext!
    
    override func setUp() async throws {
        let container = try ModelContainer(
            for: TimeZoneLocation.self, LocationGroup.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        modelContext = ModelContext(container)
        viewModel = ZoneSyncViewModel(modelContext: modelContext)
    }
    
    func testAddLocation() async throws {
        await viewModel.addLocation(name: "New York", timezone: "America/New_York")
        XCTAssertEqual(viewModel.locations.count, 1)
        XCTAssertEqual(viewModel.locations.first?.name, "New York")
    }
    
    func testRemoveLocation() async throws {
        await viewModel.addLocation(name: "New York", timezone: "America/New_York")
        XCTAssertEqual(viewModel.locations.count, 1)
        
        if let location = viewModel.locations.first {
            await viewModel.removeLocation(location)
            XCTAssertEqual(viewModel.locations.count, 0)
        }
    }
    
    func testIsWorkHours() async throws {
        let location = TimeZoneLocation(
            name: "Test",
            timezone: "America/New_York",
            order: 0,
            workHourStart: 9,
            workHourEnd: 17
        )
        
        // 10 AM should be work hours
        let workTime = Calendar.current.date(bySettingHour: 10, minute: 0, second: 0, of: Date())!
        XCTAssertTrue(viewModel.isWorkHours(location, date: workTime))
        
        // 8 PM should not be work hours
        let offTime = Calendar.current.date(bySettingHour: 20, minute: 0, second: 0, of: Date())!
        XCTAssertFalse(viewModel.isWorkHours(location, date: offTime))
    }
}
