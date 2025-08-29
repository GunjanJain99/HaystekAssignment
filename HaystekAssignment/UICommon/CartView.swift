

import SwiftUI

struct CartView: View {
    @ObservedObject var viewModel: ProductViewModel
    @State private var showingThankYou = false

    var body: some View {
        VStack {
            if viewModel.cartItems.isEmpty {
                Text("Your cart is empty.")
                    .foregroundColor(.secondary)
                    .padding()
            } else {
                List {
                    ForEach(viewModel.cartItems) { item in
                        HStack {
                            AsyncImage(url: URL(string: item.image)) { image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 50)
                            .cornerRadius(5)

                            VStack(alignment: .leading) {
                                Text(item.title)
                                    .font(.headline)
                                Text("$\(item.price, specifier: "%.2f")")
                                    .font(.subheadline)
                                    .foregroundColor(.green)
                            }
                            Spacer()
                        }
                    }
                }

                Button("Checkout") {
                    showingThankYou = true
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding()
            }
        }
        .navigationTitle("Cart")
        .alert("Thank You!", isPresented: $showingThankYou) {
            Button("OK") {
                viewModel.cartItems.removeAll()
            }
        } message: {
            Text("Your order has been placed successfully.")
        }
    }
}
