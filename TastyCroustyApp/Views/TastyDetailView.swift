import SwiftUI

struct TastyDetailView: View {
    let location: TastyLocation
    @Environment(\.dismiss) private var dismiss
    @State private var showSafari = false

    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 24) {
                    Text(location.name)
                        .font(.largeTitle)
                        .bold()
                        .padding(.top)

                    VStack(spacing: 8) {
                        Text("🎉 Félicitations ! 🎉")
                            .font(.title3)
                            .bold()
                            .multilineTextAlignment(.center)

                        Text("Tu viens d’économiser **15%** sur ta commande")
                            .multilineTextAlignment(.center)
                    }

                    VStack(spacing: 8) {
                        Text("👉 La prochaine étape ?")
                            .font(.title3)
                            .bold()
                            .multilineTextAlignment(.center)

                        VStack(alignment: .leading, spacing: 6) {
                            Text("1. Clique sur le bouton pour aller sur le store")
                            Text("2. Connecte-toi à ton compte Uber Eats (si ce n’est pas déjà fait)")
                            Text("3. Passe ta commande et enjoy ton Tasty Crousty !")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
            }

            Spacer()

            if let url = URL(string: location.website) {
                Button(action: {
                    showSafari = true
                }) {
                    Text("Commander")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(0)
                }
                .sheet(isPresented: $showSafari) {
                    SafariView(url: url)
                        .ignoresSafeArea()
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .navigationTitle(location.name)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.backward")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.black)
                        .accessibilityLabel("Back")
                }
            }
        }
    }
}
