//
//  GradientCardView.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//

import UIKit

class GradientCardView: UIView {
    private let gradientLayer = CAGradientLayer()

    init(colors: [CGColor]) {
        super.init(frame: .zero)
        gradientLayer.colors = colors
        gradientLayer.cornerRadius = 12
        layer.cornerRadius = 12
        layer.insertSublayer(gradientLayer, at: 0)
        clipsToBounds = true
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
}
