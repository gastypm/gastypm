import CoreLocation
import SwiftUI

struct AddPlaceSheet: View {
    let coordinate: CLLocationCoordinate2D
    let onSave: (GlutenFreePlace) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var category: PlaceCategory = .restaurant
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Place Details") {
                    TextField("Name (e.g. The Green Bowl)", text: $name)

                    Picker("Category", selection: $category) {
                        ForEach(PlaceCategory.allCases, id: \.self) { cat in
                            Label(cat.rawValue, systemImage: cat.icon).tag(cat)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Gluten-Free Notes") {
                    ZStack(alignment: .topLeading) {
                        if notes.isEmpty {
                            Text("e.g. Dedicated GF menu, ask for allergen card")
                                .foregroundStyle(.secondary)
                                .padding(.top, 8)
                                .padding(.leading, 4)
                                .allowsHitTesting(false)
                        }
                        TextEditor(text: $notes)
                            .frame(minHeight: 80)
                    }
                }

                Section("Location") {
                    LabeledContent("Latitude") {
                        Text(String(format: "%.5f", coordinate.latitude))
                            .foregroundStyle(.secondary)
                    }
                    LabeledContent("Longitude") {
                        Text(String(format: "%.5f", coordinate.longitude))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("New Place")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let place = GlutenFreePlace(
                            name: name.trimmingCharacters(in: .whitespaces),
                            category: category,
                            coordinate: coordinate,
                            notes: notes
                        )
                        onSave(place)
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
