

import SwiftUI

@main
struct HaystekAssignmentApp: App {
    @StateObject var productVM = ProductViewModel()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(productVM)
        }
    }
}
