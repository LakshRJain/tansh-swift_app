//
//  ProductCell.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//

import UIKit

final class ProductCell: UICollectionViewCell {

    static let reuseIdentifier = "ProductCell"

    let imageView = UIImageView()
    let nameLabel = UILabel()
    let priceLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 20
        contentView.layer.borderColor = UIColor.gray.cgColor
        contentView.layer.shadowOpacity = 0.12
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowRadius = 4
        
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 16

        nameLabel.font = UIFont(name: "Poppins-Regular", size: 16)
        nameLabel.textColor = .black

        priceLabel.font = UIFont(name: "Poppins-Medium", size: 16)
        priceLabel.textColor = UIColor(
            red: 97/255,
            green: 21/255,
            blue: 140/255,
            alpha: 1
        )

        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(priceLabel)

        imageView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            imageView.heightAnchor.constraint(equalToConstant: 180),

            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),

            priceLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    func configure(product: Product) {
        imageView.image = UIImage(named: product.image)
        nameLabel.text = product.name
        priceLabel.text = product.price
    }
}
