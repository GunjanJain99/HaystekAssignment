

import SwiftUI

struct ProductGridView: View {
    let products: [Product]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(products) { product in
                NavigationLink(destination: ProductDetailView(product: product)) {
                    ProductGridItemView(product: product)
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
    }
}
