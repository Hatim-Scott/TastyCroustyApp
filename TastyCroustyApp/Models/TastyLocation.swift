import Foundation
import CoreLocation

struct TastyLocation: Identifiable, Hashable {
    let id: String
    let name: String
    let coordinate: CLLocation
    let website: String
}
