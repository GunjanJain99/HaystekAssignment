


import Foundation

class ProductViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var cartItems: [Product] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchProducts() {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            errorMessage = "Invalid URL"
            return
        }
        isLoading = true
        errorMessage = nil
        URLSession.shared.dataTask(with: url) { data, response, error in DispatchQueue.main.async { self.isLoading = false
            
            if let error = error {
                self.errorMessage = "Request failed: \(error.localizedDescription)"
                return
            }
            
            guard let data = data else { self.errorMessage = "No data received"
                return
            }
            do {
                self.products = try JSONDecoder().decode([Product].self, from: data)
            } catch {
                self.errorMessage = "Decoding error: \(error.localizedDescription)"
            } } }.resume() }
    
    // Add to Cart
    func addToCart(product: Product) { if !cartItems.contains(where: { $0.id == product.id }) { cartItems.append(product) }
    }
    
    // Remove from Cart
    func removeFromCart(product: Product) { cartItems.removeAll { $0.id == product.id } }
    
    // Check if product is in cart
    func isInCart(_ product: Product) -> Bool { return cartItems.contains { $0.id == product.id }
 }
}
