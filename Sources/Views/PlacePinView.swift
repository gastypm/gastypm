import SwiftUI

struct PlacePinView: View {
    let place: GlutenFreePlace

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(place.category.color)
                    .frame(width: 36, height: 36)
                    .shadow(radius: 2)
                Image(systemName: place.category.icon)
                    .foregroundStyle(.white)
                    .font(.system(size: 16, weight: .semibold))
            }
            Image(systemName: "arrowtriangle.down.fill")
                .font(.system(size: 10))
                .foregroundStyle(place.category.color)
                .offset(y: -2)
        }
    }
}
