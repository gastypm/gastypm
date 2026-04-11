import SwiftUI

struct PlaceDetailSheet: View {
    let place: GlutenFreePlace
    let onUpdate: (GlutenFreePlace) -> Void
    let onDelete: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var isEditing = false
    @State private var editedName = ""
    @State private var editedCategory: PlaceCategory = .restaurant
    @State private var editedNotes = ""
    @State private var showDeleteAlert = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(currentCategory.color)
                                .frame(width: 44, height: 44)
                            Image(systemName: currentCategory.icon)
                                .foregroundStyle(.white)
                                .font(.title3)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            if isEditing {
                                TextField("Name", text: $editedName)
                                    .font(.headline)
                                Picker("", selection: $editedCategory) {
                                    ForEach(PlaceCategory.allCases, id: \.self) { cat in
                                        Text(cat.rawValue).tag(cat)
                                    }
                                }
                                .labelsHidden()
                                .pickerStyle(.menu)
                            } else {
                                Text(place.name)
                                    .font(.headline)
                                Text(place.category.rawValue)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Gluten-Free Notes") {
                    if isEditing {
                        TextEditor(text: $editedNotes)
                            .frame(minHeight: 80)
                    } else {
                        Text(place.notes.isEmpty ? "No notes added." : place.notes)
                            .foregroundStyle(place.notes.isEmpty ? .secondary : .primary)
                    }
                }

                Section("Details") {
                    LabeledContent("Added") {
                        Text(place.dateAdded.formatted(date: .abbreviated, time: .omitted))
                            .foregroundStyle(.secondary)
                    }
                    LabeledContent("Latitude") {
                        Text(String(format: "%.5f", place.latitude))
                            .foregroundStyle(.secondary)
                    }
                    LabeledContent("Longitude") {
                        Text(String(format: "%.5f", place.longitude))
                            .foregroundStyle(.secondary)
                    }
                }

                if !isEditing {
                    Section {
                        Button(role: .destructive) {
                            showDeleteAlert = true
                        } label: {
                            Label("Delete Place", systemImage: "trash")
                        }
                    }
                }
            }
            .navigationTitle(isEditing ? "Edit Place" : "Place Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    if isEditing {
                        Button("Cancel") { isEditing = false }
                    } else {
                        Button("Done") { dismiss() }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    if isEditing {
                        Button("Save") {
                            var updated = place
                            updated.name = editedName.trimmingCharacters(in: .whitespaces)
                            updated.category = editedCategory
                            updated.notes = editedNotes
                            onUpdate(updated)
                            isEditing = false
                        }
                        .disabled(editedName.trimmingCharacters(in: .whitespaces).isEmpty)
                    } else {
                        Button("Edit") {
                            editedName = place.name
                            editedCategory = place.category
                            editedNotes = place.notes
                            isEditing = true
                        }
                    }
                }
            }
            .alert("Delete Place", isPresented: $showDeleteAlert) {
                Button("Delete", role: .destructive) {
                    onDelete()
                    dismiss()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to delete \"\(place.name)\"? This cannot be undone.")
            }
        }
    }

    private var currentCategory: PlaceCategory {
        isEditing ? editedCategory : place.category
    }
}
