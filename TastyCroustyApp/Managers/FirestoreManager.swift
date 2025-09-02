import SwiftUI
import FirebaseFirestore
import CoreLocation

class TastyViewModel: ObservableObject {
    @Published var tastyLocations: [TastyLocation] = []
    
    private var db = Firestore.firestore()
    
    func fetchTastyLocations() {
        db.collection("locations").getDocuments { snapshot, error in
            guard let documents = snapshot?.documents, error == nil else {
                print("Error fetching documents: \(error?.localizedDescription ?? "")")
                return
            }
            
            var locations: [TastyLocation] = []
            
            for doc in documents {
                let data = doc.data()
                
                if let name = data["Name"] as? String,
                   let webstore = data["Webstore"] as? String,
                   let geopoint = data["Location"] as? GeoPoint {
                    
                    let location = TastyLocation(
                        name: name,
                        coordinate: CLLocation(latitude: geopoint.latitude, longitude: geopoint.longitude),
                        website: webstore
                    )
                    locations.append(location)
                }
            }
            
            DispatchQueue.main.async {
                self.tastyLocations = locations
            }
        }
    }
}
