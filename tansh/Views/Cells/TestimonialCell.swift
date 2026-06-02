//
//  TestimonialCell.swift
//  tansh
//
//  Created by Laksh on 30/05/26.
//

import UIKit

class TestimonialCell: UICollectionViewCell {
    static let reuseIdentifier = "TestimonialCell"
    
    private let cardView = UIView()
    private let avatarView = UIView()
    private let avatarLabel = UILabel()
    private let nameLabel = UILabel()
    private let starsStack = UIStackView()
    private let reviewLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        // Card
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 20
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowOffset = CGSize(width: 0, height: 4)
        cardView.layer.shadowRadius = 12
        contentView.addSubview(cardView)
        
        // Avatar circle
        avatarView.backgroundColor = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)
        avatarView.layer.cornerRadius = 40
        cardView.addSubview(avatarView)
        
        // Avatar initial letter
        avatarLabel.textColor = .white
        avatarLabel.font = UIFont(name: "Poppins-Bold", size: 28) ?? UIFont.boldSystemFont(ofSize: 28)
        avatarLabel.textAlignment = .center
        avatarView.addSubview(avatarLabel)
        
        // Name
        nameLabel.textColor = .black
        nameLabel.font = UIFont(name: "Poppins-Bold", size: 16) ?? UIFont.boldSystemFont(ofSize: 16)
        nameLabel.textAlignment = .center
        cardView.addSubview(nameLabel)
        
        // Stars
        starsStack.axis = .horizontal
        starsStack.spacing = 6
        starsStack.alignment = .center
        starsStack.distribution = .fill
        cardView.addSubview(starsStack)
        
        // Review
        reviewLabel.textColor = UIColor(white: 0.35, alpha: 1)
        reviewLabel.font = UIFont(name: "Poppins-Regular", size: 14) ?? UIFont.systemFont(ofSize: 14)
        reviewLabel.textAlignment = .center
        reviewLabel.numberOfLines = 0
        cardView.addSubview(reviewLabel)
        
        // Layout
        [cardView, avatarView, avatarLabel, nameLabel, starsStack, reviewLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            avatarView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 30),
            avatarView.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 80),
            avatarView.heightAnchor.constraint(equalToConstant: 80),
            
            avatarLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            
            nameLabel.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 14),
            nameLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            
            starsStack.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10),
            starsStack.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            starsStack.heightAnchor.constraint(equalToConstant: 28),
            
            reviewLabel.topAnchor.constraint(equalTo: starsStack.bottomAnchor, constant: 14),
            reviewLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 24),
            reviewLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -24),
            reviewLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -50)
        ])
    }
    
    func configure(with testimonial: Testimonial) {
        avatarLabel.text = String(testimonial.name.prefix(1))
        nameLabel.text = testimonial.name
        reviewLabel.text = testimonial.review
        
        starsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for i in 1...5 {
            let star = UIImageView()
            let filled = i <= testimonial.rating
            star.image = UIImage(systemName: filled ? "star.fill" : "star")
            star.tintColor = UIColor(red: 255/255, green: 184/255, blue: 0/255, alpha: 1)
            star.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                star.widthAnchor.constraint(equalToConstant: 26),
                star.heightAnchor.constraint(equalToConstant: 26)
            ])
            starsStack.addArrangedSubview(star)
        }
    }
}
