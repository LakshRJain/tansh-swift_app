//
//  HomeViewController+CollectionView.swift
//  tansh
//
//  Created by Laksh on 29/05/26.
//


import UIKit

extension ViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        if collectionView == self.collectionView || collectionView == self.collectionView2 || collectionView == collectionView3{
            return images.count
        }
        if collectionView == productCollectionView {
            return products.count
        }
        if collectionView == trendingCollectionView || collectionView == trendingCollectionView2 || collectionView == trendingCollectionView3{
            return trendingProducts.count
        }
        if collectionView == newArrivalCollectionView {
            return newArrivalProducts.count
        }
        if collectionView == testimonialCollectionView {
            return testimonials.count
        }

        return options.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        if collectionView == self.collectionView || collectionView == self.collectionView2 || collectionView == collectionView3{

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "cell",
                for: indexPath
            ) as! ImageCell

            cell.imageView.image = UIImage(named: images[indexPath.row])

            return cell
        }
        if collectionView == productCollectionView {

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: ProductCell.reuseIdentifier,
                for: indexPath
            ) as! ProductCell

            cell.configure(product: products[indexPath.item])

            return cell
        }
        if collectionView == trendingCollectionView || collectionView == trendingCollectionView2 || collectionView == trendingCollectionView3{

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: ProductCell.reuseIdentifier,
                for: indexPath
            ) as! ProductCell

            cell.configure(product: trendingProducts[indexPath.item])

            return cell
        }
        if collectionView == newArrivalCollectionView {
            
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: ProductCell.reuseIdentifier,
                for: indexPath
            ) as! ProductCell

            cell.configure(product: newArrivalProducts[indexPath.item])

            return cell
        }
        if collectionView == testimonialCollectionView {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: TestimonialCell.reuseIdentifier, for: indexPath) as! TestimonialCell
            cell.configure(with: testimonials[indexPath.item])
            return cell
        }
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: optionCell.reuseIdentifier,
            for: indexPath
        ) as! optionCell

        let item = options[indexPath.item]

        cell.configure(
            title: item.title,
            BgColor: item.bgColor,
            imageName: item.icon
        )

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 12
        let width = (collectionView.frame.width - spacing) / 2
        if collectionView == self.optionCollectionView {
            return CGSize(width: width, height: 80)
        }
        if collectionView == productCollectionView {
            return CGSize(width: width, height: 270)
        }
        if collectionView == trendingCollectionView || collectionView == trendingCollectionView2 || collectionView == trendingCollectionView3{
            return CGSize(width: width, height: 270)
        }
        if collectionView == newArrivalCollectionView {
            return CGSize(width: width, height: 270)
        }
        if collectionView == testimonialCollectionView {
            return CGSize(width: collectionView.frame.width, height: 340)
        }
        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }
    
    
}


