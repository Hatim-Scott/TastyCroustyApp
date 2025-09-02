import SwiftUI
import CoreLocation
import FirebaseFirestore

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var navigationPath = NavigationPath()
    @State private var hasNavigatedToNearest = false
    @StateObject private var viewModel = TastyViewModel()

    init() {
        NavigationBarTheme.setup()
    }

    func findNearestTasty(from userLocation: CLLocation) -> TastyLocation? {
        viewModel.tastyLocations.min {
            userLocation.distance(from: $0.coordinate) < userLocation.distance(from: $1.coordinate)
        }
    }

    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack {
                List(viewModel.tastyLocations, id: \.self) { location in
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
            .navigationTitle("Tasty Crousty")
            .navigationDestination(for: TastyLocation.self) { location in
                TastyDetailView(location: location)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .onAppear {
                viewModel.fetchTastyLocations() // load data from Firebase
            }
            .onChange(of: locationManager.location) { oldValue, newValue in
                guard !hasNavigatedToNearest,
                      let loc = newValue,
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
