import Foundation
import SwiftData

@Model
final class Item {
    
    // MARK: - Properties
    
    private(set) var timestamp: Date
    
    // MARK: - Init
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
