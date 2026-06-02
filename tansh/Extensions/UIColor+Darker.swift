//
//  UIColor+Darker.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//

import UIKit

extension UIColor {
    func darker(by percentage: CGFloat = 0.2) -> UIColor {
        var hue: CGFloat = 0
        var saturation: CGFloat = 0
        var brightness: CGFloat = 0
        var alpha: CGFloat = 0

        getHue(&hue,
            saturation: &saturation,
            brightness: &brightness,
            alpha: &alpha)

        return UIColor(
            hue: hue,
            saturation: saturation,
            brightness: max(brightness - percentage, 0),
            alpha: alpha
        )
    }
}
