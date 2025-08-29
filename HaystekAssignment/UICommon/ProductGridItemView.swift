

import SwiftUI

// MARK: - Category Grid Item View
struct ProductGridItemView: View {
    @EnvironmentObject var viewModel: ProductViewModel // Shared ViewModel
    let product: Product

    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: URL(string: product.image)) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 100)
                .cornerRadius(10)
                
                Button(action: {
                    if viewModel.isInCart(product) {
                        viewModel.removeFromCart(product: product)
                    } else {
                        viewModel.addToCart(product: product)
                    }
                }) {
                    Image(systemName: viewModel.isInCart(product) ? "heart.fill" : "heart")
                        .foregroundColor(viewModel.isInCart(product) ? .red : .gray)
                        .padding(6)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 3)
                        .padding(6)
                }
            }
            
            Text(product.title)
                .font(.headline)
                .lineLimit(2)
            
            Text("$\(product.price, specifier: "%.2f")")
                .font(.subheadline)
                .foregroundColor(.green)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}
#Preview {
    let sample = Product(
        id: 1,
        title: "Sample Product",
        price: 99.99,
        description: "Sample Description",
        category: "Test",
        image: "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg",
        rating: Rating(rate: 4.5, count: 100)
    )
    ProductGridItemView(product: sample)
        .environmentObject(ProductViewModel())
        .previewLayout(.sizeThatFits)
}
