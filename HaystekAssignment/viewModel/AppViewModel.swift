


import Foundation
import Combine

class AppViewModel: ObservableObject {
    static let shared = AppViewModel()

    @Published var selectTab: Int = 0
    @Published var txtSearch: String = ""
}
