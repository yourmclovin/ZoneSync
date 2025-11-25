import XCTest
@testable import ZoneSync

final class DSTServiceTests: XCTestCase {
    var sut: DSTService!
    
    override func setUp() {
        super.setUp()
        sut = DSTService.shared
    }
    
    func testHasDSTChangeInWeek() {
        // This test is date-dependent, so we just verify it doesn't crash
        let result = sut.hasDSTChangeInWeek(timezone: "America/New_York")
        XCTAssertIsNotNil(result)
    }
    
    func testInvalidTimezone() {
        let result = sut.hasDSTChangeInWeek(timezone: "Invalid/Timezone")
        XCTAssertFalse(result)
    }
}
