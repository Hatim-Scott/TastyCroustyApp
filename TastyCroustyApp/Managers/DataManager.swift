import SwiftUI
import CoreLocation

func loadTastyLocations() -> [TastyLocation] {
    guard let url = Bundle.main.url(forResource: "tasty_locations", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let decoded = try? JSONDecoder().decode([TastyLocationJSON].self, from: data) else {
        return []
    }
    
    // Convert to your original struct with CLLocation
    return decoded.map {
        TastyLocation(
            name: $0.name,
            coordinate: CLLocation(latitude: $0.coordinate.latitude, longitude: $0.coordinate.longitude),
            website: $0.website
        )
    }
}
