import Foundation

final class TimeZoneService {
    static let shared = TimeZoneService()
    
    func getTimeZones() -> [String] {
        TimeZone.knownTimeZoneIdentifiers.sorted()
    }
    
    func convertTime(_ date: Date, from: TimeZone, to: TimeZone) -> Date {
        let offset = TimeInterval(to.secondsFromGMT() - from.secondsFromGMT())
        return date.addingTimeInterval(offset)
    }
}
