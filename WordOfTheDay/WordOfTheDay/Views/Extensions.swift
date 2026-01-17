import SwiftUI

// Extension for gradient corners
extension LinearGradient {
    static var topLeadingCorner: UnitPoint {
        UnitPoint(x: 0, y: 0)
    }
    
    static var bottomTrailingCorner: UnitPoint {
        UnitPoint(x: 1, y: 1)
    }
}
