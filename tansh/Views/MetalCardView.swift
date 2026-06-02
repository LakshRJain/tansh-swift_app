//
//  MetalCardView.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//

import UIKit

final class MetalCardView: UIView {
    private let gradientLayer = CAGradientLayer()

    init(subtitle: String, amount: String, dateTime: String, colors: [CGColor]) {
        super.init(frame: .zero)
        // all the setup code from your MetalCard() function goes here
        gradientLayer.colors = colors
        layer.insertSublayer(gradientLayer, at: 0)
        layer.cornerRadius = 12
        clipsToBounds = true
        setupViews(subtitle: subtitle, Amount: amount, dateTime: dateTime)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds  // ✅ no more metalCards array needed
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    
    func setupViews(subtitle:String , Amount:String , dateTime:String ) {
      
        
        let coinView = UIView();
        coinView.backgroundColor = .gray.withAlphaComponent(0.1)
        coinView.layer.cornerRadius = 10
        
        let coinImage = UIImageView(image: UIImage(systemName: "bitcoinsign.circle.fill"))
        coinImage.tintColor = .orange
        
        let gold = UILabel()
        gold.text = "Gold"
        gold.textColor = .black
        gold.font = UIFont(name: "Poppins-Medium", size: 14)
        
        let subTitle = UILabel()
        subTitle.text = subtitle
        subTitle.textColor = .gray
        subTitle.font = UIFont(name: "Poppins-Regular", size: 10)
        
        let amount = UILabel()
        amount.text = Amount
        amount.textColor = .black
        amount.font = UIFont(name: "Poppins-Regular", size: 14)
        
        let subview = UIView()
        subview.backgroundColor = .gray.withAlphaComponent(0.1)
        subview.layer.cornerRadius = 10
        
        let making = UILabel()
        making.text = "Making Charges &"
        making.textColor = .black
        making.font  = UIFont(name: "Poppins-Regular", size: 12)
        
        let update = UILabel()
        update.text = "Last updated on"
        update.textColor = .black
        update.font  = UIFont(name: "Poppins-Regular", size: 12)
        
        let date = UILabel()
        date.text = dateTime
        date.textColor = .black
        date.font  = UIFont(name: "Poppins-Regular", size: 12)
        
        addSubview(coinView)
        coinView.addSubview(coinImage)
        addSubview(gold)
        addSubview(subTitle)
        addSubview(amount)
        addSubview(subview)
        subview.addSubview(making)
        addSubview(update)
        addSubview(date)
        
        coinView.translatesAutoresizingMaskIntoConstraints = false
        coinImage.translatesAutoresizingMaskIntoConstraints = false
        gold.translatesAutoresizingMaskIntoConstraints = false
        subTitle.translatesAutoresizingMaskIntoConstraints = false
        amount.translatesAutoresizingMaskIntoConstraints = false
        subview.translatesAutoresizingMaskIntoConstraints = false
        making.translatesAutoresizingMaskIntoConstraints = false
        update.translatesAutoresizingMaskIntoConstraints  = false
        date.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            coinView.centerXAnchor.constraint(equalTo: centerXAnchor),
            coinView.topAnchor.constraint(equalTo: topAnchor , constant: 15),
            coinView.heightAnchor.constraint(equalToConstant: 40),
            coinView.widthAnchor.constraint(equalToConstant: 40),
            
            coinImage.centerXAnchor.constraint(equalTo: coinView.centerXAnchor),
            coinImage.centerYAnchor.constraint(equalTo: coinView.centerYAnchor),
            coinImage.heightAnchor.constraint(equalToConstant: 30),
            coinImage.widthAnchor.constraint(equalToConstant: 30),
            
            gold.centerXAnchor.constraint(equalTo: centerXAnchor),
            gold.topAnchor.constraint(equalTo: coinImage.bottomAnchor , constant: 10),
            
            subTitle.centerXAnchor.constraint(equalTo: centerXAnchor),
            subTitle.topAnchor.constraint(equalTo: gold.bottomAnchor , constant: 5),
            
            amount.centerXAnchor.constraint(equalTo: centerXAnchor),
            amount.topAnchor.constraint(equalTo: subTitle.bottomAnchor , constant: 5),
            
            subview.topAnchor.constraint(equalTo: amount.bottomAnchor , constant: 10),
            subview.leadingAnchor.constraint(equalTo: leadingAnchor , constant: 10),
            subview.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            subview.heightAnchor.constraint(equalToConstant: 30),
            
            making.centerXAnchor.constraint(equalTo: subview.centerXAnchor),
            making.centerYAnchor.constraint(equalTo: subview.centerYAnchor),
            
            update.topAnchor.constraint(equalTo: subview.bottomAnchor, constant: 5),
            update.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            date.topAnchor.constraint(equalTo: update.bottomAnchor ,constant: 5),
            date.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
        
    }

}
