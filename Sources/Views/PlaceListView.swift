import SwiftUI

struct PlaceListView: View {
    @Environment(PlacesStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""
    @State private var selectedPlace: GlutenFreePlace?

    var filteredPlaces: [GlutenFreePlace] {
        guard !searchText.isEmpty else { return store.places }
        return store.places.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.notes.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if store.places.isEmpty {
                    ContentUnavailableView(
                        "No Places Yet",
                        systemImage: "map.fill",
                        description: Text("Long-press on the map to add gluten-free restaurants, cafes, and shops.")
                    )
                } else {
                    List {
                        ForEach(PlaceCategory.allCases, id: \.self) { category in
                            let categoryPlaces = filteredPlaces.filter { $0.category == category }
                            if !categoryPlaces.isEmpty {
                                Section(category.rawValue) {
                                    ForEach(categoryPlaces) { place in
                                        Button {
                                            selectedPlace = place
                                        } label: {
                                            PlaceRowView(place: place)
                                        }
                                        .foregroundStyle(.primary)
                                    }
                                    .onDelete { offsets in
                                        store.delete(at: offsets, from: categoryPlaces)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Saved Places")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $searchText, prompt: "Search places")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .sheet(item: $selectedPlace) { place in
                PlaceDetailSheet(
                    place: place,
                    onUpdate: { updated in store.update(updated) },
                    onDelete: {
                        store.delete(place)
                        selectedPlace = nil
                    }
                )
            }
        }
    }
}

struct PlaceRowView: View {
    let place: GlutenFreePlace

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(place.category.color.opacity(0.15))
                    .frame(width: 40, height: 40)
                Image(systemName: place.category.icon)
                    .foregroundStyle(place.category.color)
                    .font(.system(size: 18))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(place.name)
                    .font(.headline)
                if !place.notes.isEmpty {
                    Text(place.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
        }
        .padding(.vertical, 2)
    }
}
