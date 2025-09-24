

import Foundation
import UIKit
import DynamicColor

class ColorManager {
    
    static let shared = ColorManager()  // Singleton
    
    private init() {}
    
    private let baseColor = UIColor(hexString: "#3498db")
    
    func gradientPalette(for count: Int) -> [UIColor] {
        guard count > 0 else { return [] }
        if count == 1 {
            return [baseColor]
        }
        return (0..<count).map { i in
            let fraction = CGFloat(i) / CGFloat(count - 1)
            return baseColor.darkened(amount: fraction * 0.4)
            
        }
    }
}
