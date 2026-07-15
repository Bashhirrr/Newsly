//
//  Extension.swift
//  Newsly
//
//  Created by WB-DB-L12216 on 18/03/2026.
//

import Foundation
import UIKit


extension UIColor {
    static let newslyPrimary = UIColor(red: 27/255.0, green: 27/255.0, blue: 29/255.0, alpha: 1.0)
    static let newslySubtle  = UIColor(red: 27/255.0, green: 27/255.0, blue: 29/255.0, alpha: 0.05)
    static let newslyUnreadBlue = UIColor(red: 0/255, green: 122/255, blue: 255/255, alpha: 1)
    static let newslyUnreadBackgound = UIColor(red: 248/255, green: 250/255, blue: 252/255, alpha: 1.0)
    static let newslyGray = UIColor(red: 51/255, green: 65/255, blue: 85/255, alpha: 0.1)
}

extension UIFont {
    static func newslyBody(size: CGFloat) -> UIFont{
        return UIFont(name: "Georgia", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    static func newslyBold(size: CGFloat) -> UIFont{
        return UIFont(name: "Georgia-Bold", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    static func newslyDetailsBody(size: CGFloat) -> UIFont{
        return UIFont(name: "AvenirNext-Regular", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    static func newslyDetailsBold(size: CGFloat) -> UIFont{
        return UIFont(name: "AvenirNext-Bold", size: size) ?? UIFont.systemFont(ofSize: size)
    }
}

extension UIView {
    func applyCardStyle(cornerRadius: CGFloat = 20, color: UIColor = .white) {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = color
        layer.cornerRadius = cornerRadius
    }
}
