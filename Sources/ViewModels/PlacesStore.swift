import Foundation
import Observation

@Observable
final class PlacesStore {
    var places: [GlutenFreePlace] = []

    private let storageKey = "glutenFreePlaces"

    init() {
        load()
    }

    func add(_ place: GlutenFreePlace) {
        places.append(place)
        save()
    }

    func update(_ place: GlutenFreePlace) {
        if let index = places.firstIndex(where: { $0.id == place.id }) {
            places[index] = place
            save()
        }
    }

    func delete(_ place: GlutenFreePlace) {
        places.removeAll { $0.id == place.id }
        save()
    }

    func delete(at offsets: IndexSet, from list: [GlutenFreePlace]) {
        let idsToDelete = offsets.map { list[$0].id }
        places.removeAll { idsToDelete.contains($0.id) }
        save()
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let decoded = try? JSONDecoder().decode([GlutenFreePlace].self, from: data)
        else { return }
        places = decoded
    }

    private func save() {
        guard let encoded = try? JSONEncoder().encode(places) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}
