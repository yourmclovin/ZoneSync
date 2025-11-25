import Foundation

final class DSTService {
    static let shared = DSTService()
    
    func hasDSTChangeInWeek(timezone: String) -> Bool {
        guard let tz = TimeZone(identifier: timezone) else { return false }
        
        let now = Date()
        let calendar = Calendar.current
        let nextWeek = calendar.date(byAdding: .day, value: 7, to: now) ?? now
        
        let isDSTNow = tz.isDaylightSavingTime(for: now)
        let isDSTNextWeek = tz.isDaylightSavingTime(for: nextWeek)
        
        return isDSTNow != isDSTNextWeek
    }
}
