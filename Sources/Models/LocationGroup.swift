import SwiftData
import Foundation

@Model
final class LocationGroup {
    @Attribute(.unique) var id: String
    var name: String
    @Relationship(deleteRule: .cascade) var locations: [TimeZoneLocation]
    var createdAt: Date
    
    init(
        id: String = UUID().uuidString,
        name: String,
        locations: [TimeZoneLocation] = []
    ) {
        self.id = id
        self.name = name
        self.locations = locations
        self.createdAt = .now
    }
}
