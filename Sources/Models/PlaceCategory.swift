import SwiftUI

enum PlaceCategory: String, CaseIterable, Codable {
    case restaurant = "Restaurant"
    case cafe = "Cafe"
    case shop = "Shop"

    var icon: String {
        switch self {
        case .restaurant: return "fork.knife"
        case .cafe: return "cup.and.saucer.fill"
        case .shop: return "cart.fill"
        }
    }

    var color: Color {
        switch self {
        case .restaurant: return .orange
        case .cafe: return .brown
        case .shop: return .green
        }
    }
}
