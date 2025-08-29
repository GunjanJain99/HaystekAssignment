

import SwiftUI

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: product.image)) { image in
                    image.resizable()
                         .scaledToFit()
                         .frame(height: 300)
                } placeholder: {
                    ProgressView()
                }

                Text(product.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Text("$\(product.price, specifier: "%.2f")")
                    .font(.title2)
                    .foregroundColor(.green)

                Text(product.description)
                    .font(.body)
                    .padding()

                Spacer()
            }
        }
        .navigationTitle("Details")
    }
}
