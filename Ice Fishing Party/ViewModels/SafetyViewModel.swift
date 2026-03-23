import Foundation
import SwiftUI
import Combine

class SafetyViewModel: ObservableObject {
    @Published var allTasksVoluntary = false
    @Published var canRefuseWithoutPenalty = false
    @Published var smallIcePieces = false
    @Published var maxThirtySeconds = false
    @Published var entertainmentOnly = false
    
    var allChecked: Bool {
        allTasksVoluntary && canRefuseWithoutPenalty && smallIcePieces && maxThirtySeconds && entertainmentOnly
    }
    
    func accept() {
        // Will be handled by the view
    }
}

