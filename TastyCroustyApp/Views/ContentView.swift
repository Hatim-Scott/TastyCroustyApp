import SwiftUI
import CoreLocation
import FirebaseFirestore

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var navigationPath = NavigationPath()
    @State private var hasNavigatedToNearest = false
    @StateObject private var viewModel = TastyViewModel()
    @State private var showList = false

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
            MapView(
                tastyLocations: viewModel.tastyLocations,
                userLocation: locationManager.location,
                onSelect: { location in
                    navigationPath.append(location)
                }
            )
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Tasty Crousty")
                        .font(.custom("Pricedown-Black", size: 40))
                        .foregroundColor(.black)
                        .accessibilityAddTraits(.isHeader)
                        .padding(.bottom)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showList.toggle() }) {
                        Image(systemName: "list.bullet")
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .tint(.black)
                }
            }
 
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color(.systemPink), for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .navigationBarTitleDisplayMode(.inline)


            .sheet(isPresented: $showList) {
                RestaurantListView(
                    locations: viewModel.tastyLocations,
                    onSelect: { location in
                        showList = false
                        navigationPath.append(location)
                    }
                )
            }


            .navigationDestination(for: TastyLocation.self) { location in
                TastyDetailView(location: location)
                    .navigationBarTitleDisplayMode(.inline)
            }


            .task {
                viewModel.fetchTastyLocations()
            }


            .onChange(of: locationManager.location, initial: false) { oldValue, newValue in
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
