import MapKit
import SwiftUI

struct ContentView: View {
    @Environment(PlacesStore.self) private var store
    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var pendingCoordinate: CLLocationCoordinate2D?
    @State private var showAddSheet = false
    @State private var selectedPlace: GlutenFreePlace?
    @State private var showList = false

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            MapReader { proxy in
                Map(position: $cameraPosition) {
                    UserAnnotation()
                    ForEach(store.places) { place in
                        Annotation(place.name, coordinate: place.coordinate, anchor: .bottom) {
                            PlacePinView(place: place)
                                .onTapGesture {
                                    selectedPlace = place
                                }
                        }
                    }
                }
                .mapControls {
                    MapUserLocationButton()
                    MapCompassButton()
                    MapScaleView()
                }
                .simultaneousGesture(
                    LongPressGesture(minimumDuration: 0.5)
                        .sequenced(before: DragGesture(minimumDistance: 0, coordinateSpace: .local))
                        .onEnded { value in
                            if case .second(true, let drag) = value,
                               let location = drag?.location,
                               let coord = proxy.convert(location, from: .local)
                            {
                                pendingCoordinate = coord
                                showAddSheet = true
                            }
                        }
                )
            }

            VStack(spacing: 12) {
                Button {
                    showList = true
                } label: {
                    Image(systemName: "list.bullet")
                        .font(.title3)
                        .padding(12)
                }
                .buttonStyle(.borderedProminent)
                .clipShape(Circle())
                .tint(.green)
            }
            .padding(.trailing, 16)
            .padding(.bottom, 40)
        }
        .ignoresSafeArea()
        .sheet(isPresented: $showAddSheet) {
            if let coordinate = pendingCoordinate {
                AddPlaceSheet(coordinate: coordinate) { newPlace in
                    store.add(newPlace)
                }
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
        .sheet(isPresented: $showList) {
            PlaceListView()
        }
    }
}
