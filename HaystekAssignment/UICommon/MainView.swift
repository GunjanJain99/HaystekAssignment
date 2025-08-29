
import SwiftUI

struct MainView: View {
    @StateObject var viewModel = ProductViewModel()

    var body: some View {
        NavigationView {
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if let error = viewModel.errorMessage {
                    Text(error).foregroundColor(.red)
                } else {
                    ProductGridView(product: viewModel.products)
                        .environmentObject(viewModel)
                }
            }
            .onAppear { viewModel.fetchProducts() }
            .navigationTitle("Shop")
            .navigationBarItems(trailing: CartButton(viewModel: viewModel))
        }
    }
}

#Preview {
    MainView()
}
