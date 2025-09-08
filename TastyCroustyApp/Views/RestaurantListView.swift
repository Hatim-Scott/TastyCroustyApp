import SwiftUI

struct RestaurantListView: View {
    let locations: [TastyLocation]
    let onSelect: (TastyLocation) -> Void

    var body: some View {
        NavigationStack {
            List(locations, id: \.self) { location in
                Button {
                    onSelect(location)
                } label: {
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
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Liste des restaurants")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
