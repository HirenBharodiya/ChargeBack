//
//  UIView+CornerRadius.swift
//  ChargeBack
//
//  Created by Hiren Bharodiya on 06/11/25.
//

import UIKit

extension UIView {

    func applyCornerRadius(_ radius: CGFloat,
                           corners: UIRectCorner = .allCorners,
                           borderWidth: CGFloat = 0,
                           borderColor: UIColor = .clear) {
        
        // Apply border if needed
        layer.borderWidth = borderWidth
        layer.borderColor = borderColor.cgColor
        
        // If all corners, use normal cornerRadius
        if corners == .allCorners {
            layer.cornerRadius = radius
            layer.masksToBounds = true
        } else {
            // Round only specific corners
            let path = UIBezierPath(
                roundedRect: self.bounds,
                byRoundingCorners: corners,
                cornerRadii: CGSize(width: radius, height: radius)
            )
            
            let mask = CAShapeLayer()
            mask.path = path.cgPath
            self.layer.mask = mask
        }
    }
    
    func makeCircular() {
        self.layer.cornerRadius = self.frame.size.height / 2
        self.layer.masksToBounds = true
    }
}
