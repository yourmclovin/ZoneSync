import SwiftData
import Foundation

@Model
final class TimeZoneLocation {
    @Attribute(.unique) var id: String
    var name: String
    var timezone: String // e.g., "America/New_York"
    var order: Int
    var isHome: Bool = false
    var workHourStart: Int = 9
    var workHourEnd: Int = 17
    var createdAt: Date
    
    init(
        id: String = UUID().uuidString,
        name: String,
        timezone: String,
        order: Int,
        isHome: Bool = false,
        workHourStart: Int = 9,
        workHourEnd: Int = 17
    ) {
        self.id = id
        self.name = name
        self.timezone = timezone
        self.order = order
        self.isHome = isHome
        self.workHourStart = workHourStart
        self.workHourEnd = workHourEnd
        self.createdAt = .now
    }
    
    var timeZone: TimeZone? {
        TimeZone(identifier: timezone)
    }
    
    func currentTime() -> Date {
        var calendar = Calendar.current
        calendar.timeZone = timeZone ?? .current
        return Date()
    }
}
