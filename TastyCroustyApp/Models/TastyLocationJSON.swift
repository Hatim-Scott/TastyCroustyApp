struct TastyLocationJSON: Codable {
    let name: String
    let coordinate: Coordinate
    let website: String
    
    struct Coordinate: Codable {
        let latitude: Double
        let longitude: Double
    }
}
