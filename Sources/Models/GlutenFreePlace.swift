import CoreLocation
import Foundation

struct GlutenFreePlace: Identifiable, Codable {
    var id: UUID = UUID()
    var name: String
    var category: PlaceCategory
    var latitude: Double
    var longitude: Double
    var notes: String
    var dateAdded: Date = Date()

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(
        name: String,
        category: PlaceCategory,
        coordinate: CLLocationCoordinate2D,
        notes: String = ""
    ) {
        self.name = name
        self.category = category
        self.latitude = coordinate.latitude
        self.longitude = coordinate.longitude
        self.notes = notes
    }
}
