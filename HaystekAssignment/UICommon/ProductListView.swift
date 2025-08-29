


import SwiftUI

struct ProductListView: View {
    @StateObject private var viewModel = ProductListViewModel()
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.products) { product in
                        NavigationLink(destination: ProductDetailView(product: product)) {
                            HStack(spacing: 16) {
                                AsyncImage(url: URL(string: product.image)) { image in
                                    image.resizable()
                                         .scaledToFill()
                                         .frame(width: 80, height: 80)
                                         .clipped()
                                } placeholder: {
                                    ProgressView()
                                }
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(product.title)
                                        .font(.headline)
                                        .lineLimit(2)
                                    Text("$\(product.price, specifier: "%.2f")")
                                        .font(.subheadline)
                                        .foregroundColor(.green)
                                }
                                Spacer()
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 10).fill(Color.white))
                            .shadow(radius: 2)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Products")
            .onAppear { viewModel.fetchProducts() }
        }
    }
}

