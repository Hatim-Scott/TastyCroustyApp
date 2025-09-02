import SwiftUI

struct NavigationBarTheme {
    static func setup() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.systemPink

        if let customFont = UIFont(name: "Pricedown-Black", size: 35) {
            appearance.titleTextAttributes = [
                .foregroundColor: UIColor.black,
                .font: customFont
            ]
        } else {
            appearance.titleTextAttributes = [.foregroundColor: UIColor.black]
        }

        if let largeFont = UIFont(name: "Pricedown-Black", size: 50) {
            appearance.largeTitleTextAttributes = [
                .foregroundColor: UIColor.black,
                .font: largeFont
            ]
        } else {
            appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.black]
        }

        UINavigationBar.appearance().tintColor = .black
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
    }
}
