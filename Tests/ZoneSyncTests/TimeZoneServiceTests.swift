import XCTest
@testable import ZoneSync

final class TimeZoneServiceTests: XCTestCase {
    var sut: TimeZoneService!
    
    override func setUp() {
        super.setUp()
        sut = TimeZoneService.shared
    }
    
    func testGetTimeZones() {
        let timezones = sut.getTimeZones()
        XCTAssertGreaterThan(timezones.count, 0)
        XCTAssertTrue(timezones.contains("America/New_York"))
        XCTAssertTrue(timezones.contains("Europe/London"))
    }
    
    func testConvertTime() {
        let nyTZ = TimeZone(identifier: "America/New_York")!
        let londonTZ = TimeZone(identifier: "Europe/London")!
        
        let date = Date()
        let converted = sut.convertTime(date, from: nyTZ, to: londonTZ)
        
        // London is typically 5 hours ahead of NY
        let difference = converted.timeIntervalSince(date)
        XCTAssertGreaterThan(abs(difference), 0)
    }
}
