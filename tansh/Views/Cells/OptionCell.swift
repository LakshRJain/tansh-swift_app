//
//  OptionCell.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//

import UIKit

final class optionCell: UICollectionViewCell {
    static let reuseIdentifier = "optionCell"

    private let icon = UIImageView()
    private let titleLabel = UILabel()
    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.layer.cornerRadius = 12
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor.systemGray5.cgColor
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 0.05
        contentView.layer.shadowRadius = 2
        contentView.layer.shadowOffset = CGSize(width: 0, height: 1)
        
        let iconView = UIView()
        iconView.backgroundColor = .white
        iconView.layer.cornerRadius = 8
        
        icon.contentMode = .scaleAspectFit
    
        titleLabel.font = UIFont(name: "Poppins-Bold", size: 12)
        titleLabel.textColor = .darkGray
        titleLabel.numberOfLines = 0
     
        contentView.addSubview(iconView)
        iconView.addSubview(icon)
        contentView.addSubview(titleLabel)
        
        iconView.translatesAutoresizingMaskIntoConstraints = false
        icon.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            iconView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            iconView.heightAnchor.constraint(equalToConstant: 40),
            iconView.widthAnchor.constraint(equalToConstant: 40),
            
            icon.centerXAnchor.constraint(equalTo: iconView.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: iconView.centerYAnchor),
            icon.heightAnchor.constraint(equalToConstant: 30),
            icon.widthAnchor.constraint(equalToConstant: 30),
            
            titleLabel.centerYAnchor.constraint(equalTo: iconView.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10)
            
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(title: String, BgColor: UIColor, imageName: String) {
        titleLabel.text = title
        contentView.backgroundColor = BgColor
        icon.image = UIImage(systemName: imageName)
        icon.tintColor = BgColor.darker()
    }
}
