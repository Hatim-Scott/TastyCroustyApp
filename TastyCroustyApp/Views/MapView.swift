import SwiftUI
import MapKit
import CoreLocation

struct MapView: View {
    let tastyLocations: [TastyLocation]
    let userLocation: CLLocation?
    let onSelect: (TastyLocation) -> Void

    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {

            if let userLocation = userLocation {
                Annotation("You", coordinate: userLocation.coordinate) {
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.3))
                            .frame(width: 30, height: 30)
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 12, height: 12)
                    }
                }
            }

            ForEach(tastyLocations, id: \.self) { location in
                Annotation(location.name, coordinate: location.coordinate.coordinate) {
                    Button {
                        onSelect(location)
                    } label: {
                        VStack(spacing: 4) {
                            Image("ykwAGdW__400x400")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.green, lineWidth: 2))
                        }
                    }
                }
            }
        }
        .mapControls {
            MapCompass()
            MapPitchToggle()
            MapUserLocationButton()
        }
       /* .onAppear {
            if let userLocation = userLocation {
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: userLocation.coordinate,
                        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
                    )
                )
            } else if let first = tastyLocations.first {
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: first.coordinate.coordinate,
                        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
                    )
                )
            }
        }*/
    }
}
