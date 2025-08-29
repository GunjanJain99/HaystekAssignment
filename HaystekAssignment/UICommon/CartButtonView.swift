

import SwiftUI

struct CartButton: View {
    @ObservedObject var viewModel: ProductViewModel
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            NavigationLink(destination: CartView(viewModel: viewModel)) {
                Image(systemName: "cart")
                    .resizable()
                    .frame(width: 24, height: 24)
            }
            
            if viewModel.cartItems.count > 0 {
                Text("\(viewModel.cartItems.count)")
                    .font(.caption2)
                    .foregroundColor(.white)
                    .padding(5)
                    .background(Color.red)
                    .clipShape(Circle())
                    .offset(x: 10, y: -10)
            }
        }
    }
}
