

import SwiftUI

struct MainTabView: View {
    @ObservedObject var homeVM = AppViewModel.shared
    @StateObject var productVM = ProductViewModel()

    var body: some View {
        NavigationView {
            GeometryReader { geometry in
                ZStack {
                    VStack(spacing: 0) {
                        // Scrollable Content
                        ScrollView(showsIndicators: false) {
                            VStack {
                                if homeVM.selectTab == 0 {
                                    ProductGridView(products: productVM.products)
                                        .environmentObject(productVM)
                                        .onAppear { productVM.fetchProducts() }
                                } else if homeVM.selectTab == 1 {
                                    Text("Explore View")
                                } else if homeVM.selectTab == 2 {
                                    CartView(viewModel: productVM)
                                } else if homeVM.selectTab == 3 {
                                    Text("Favorites View")
                                } else if homeVM.selectTab == 4 {
                                    Text("Account View")
                                }
                            }
                            .padding(.bottom, 80)
                        }
                    }

                    // Bottom Tab Bar
                    VStack {
                        Spacer()
                        HStack {
                            TabButton(title: "Shop", icon: "store_tab", isSelect: homeVM.selectTab == 0) {
                                withAnimation { homeVM.selectTab = 0 }
                            }
                            TabButton(title: "Explore", icon: "explore_tab", isSelect: homeVM.selectTab == 1) {
                                withAnimation { homeVM.selectTab = 1 }
                            }
                            TabButton(title: "Cart", icon: "cart_tab", isSelect: homeVM.selectTab == 2) {
                                withAnimation { homeVM.selectTab = 2 }
                            }
                            TabButton(title: "Favourite", icon: "fav_tab", isSelect: homeVM.selectTab == 3) {
                                withAnimation { homeVM.selectTab = 3 }
                            }
                            TabButton(title: "Account", icon: "account_tab", isSelect: homeVM.selectTab == 4) {
                                withAnimation { homeVM.selectTab = 4 }
                            }
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, 10)
                        .background(Color.white)
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.15), radius: 3, x: 0, y: -2)
                        .padding(.bottom, geometry.safeAreaInsets.bottom + 4)
                    }
                }
                .edgesIgnoringSafeArea(.all)
                .navigationBarHidden(true)
            }
        }
    }
}
