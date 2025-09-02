import SwiftUI
import CoreLocation

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var navigationPath = NavigationPath()
    @State private var hasNavigatedToNearest = false
    @State private var tastyLocations: [TastyLocation] = []

    init() {
        NavigationBarTheme.setup()
    }

    func findNearestTasty(from userLocation: CLLocation) -> TastyLocation? {
        tastyLocations.min {
            userLocation.distance(from: $0.coordinate) < userLocation.distance(from: $1.coordinate)
        }
    }

    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack {
                List(tastyLocations, id: \.self) { location in
                    NavigationLink(value: location) {
                        HStack(spacing: 12) {
                            Image("ykwAGdW__400x400")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            Text(location.name)
                                .font(.headline)
                                .foregroundColor(.primary)
                        }
                        .padding(.vertical, 8)
                    }
                    .listRowBackground(Color.clear)
                    .buttonStyle(.plain)
                }
                .scrollContentBackground(.hidden)
            }
            .onAppear {
                            tastyLocations = loadTastyLocations()
                        }
            .navigationTitle("Tasty Crousty")
            .navigationDestination(for: TastyLocation.self) { location in
                TastyDetailView(location: location)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .onChange(of: locationManager.location) {
                guard !hasNavigatedToNearest,
                      let loc = locationManager.location,
                      let nearest = findNearestTasty(from: loc) else { return }
                navigationPath.append(nearest)
                hasNavigatedToNearest = true
            }
        }
    }
}


#Preview {
    NavigationStack {
                    ContentView()
                }
}
