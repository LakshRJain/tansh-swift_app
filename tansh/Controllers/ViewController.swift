//
//  ViewController.swift
//  tansh
//
//  Created by Laksh on 28/05/26.
//

import UIKit

class ViewController: UIViewController {
    
    let headerView = UIView()
    let headerColor = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    let images = ["img3", "img1", "img2", "img3", "img1"]
    var currentIndex = 0
    var timer: Timer?
    
    let pageControlStack = UIStackView()
    var indicators: [UIView] = []
    
    let categoryStack = UIStackView()
    
    let categories : [Category] = [
        Category(image: "img1", title: "Chain"),
        Category(image: "img2", title: "Chocker"),
        Category(image: "img3", title: "Diamond Rings")
    ]
    let metalStack = UIStackView()
    
    lazy var collectionView : UICollectionView = {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear

        cv.dataSource = self
        cv.delegate = self

        cv.register(ImageCell.self, forCellWithReuseIdentifier: "cell")

        return cv
    }()
    
    var metalCards: [(UIView, CAGradientLayer)] = []
    
    let options : [Option] = [
        Option(icon: "bitcoinsign.circle.fill", title: "Advance Gold Booking", bgColor: UIColor(red: 255/255, green: 249/255, blue: 222/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Adcanve Silver Booking", bgColor: UIColor(red: 234/255, green: 251/255, blue: 255/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Installment Plan", bgColor: UIColor(red: 234/255, green: 238/255, blue: 255/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Advance Amount", bgColor: UIColor(red: 255/255, green: 239/255, blue: 234/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Gold Caluculator", bgColor: UIColor(red: 234/255, green: 251/255, blue: 255/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Book My Gold/Silver", bgColor: UIColor(red: 255/255, green: 249/255, blue: 222/255, alpha: 1)),
        Option(icon: "bitcoinsign.circle.fill", title: "Custom Orders", bgColor: UIColor(red: 234/255, green: 255/255, blue: 249/255, alpha: 1)),
        
        
    ]
    
    
    lazy var optionCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 16, left: 0, bottom: 0, right: 0)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.isScrollEnabled = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(
            optionCell.self,
            forCellWithReuseIdentifier: optionCell.reuseIdentifier
        )
        
        return collectionView
    }()
    
    let box = UIImageView(image: UIImage(systemName: "cube.box.fill"))
    
    

    let products = [
        Product(image: "img1", name: "bracelet", price: "₹11176"),
        Product(image: "img2", name: "chain", price: "₹14500"),
        Product(image: "img3", name: "ring", price: "₹9800")
    ]
    
    lazy var productCollectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false

        cv.dataSource = self
        cv.delegate = self

        cv.register(
            ProductCell.self,
            forCellWithReuseIdentifier: ProductCell.reuseIdentifier
        )

        return cv
    }()
    
    let trendingProducts = [
        Product(image: "img1", name: "bracelet", price: "₹11176"),
        Product(image: "img2", name: "chain", price: "₹14500"),
        Product(image: "img3", name: "ring", price: "₹9800"),
        Product(image: "img1", name: "bracelet", price: "₹11176"),
    ]
    
    lazy var trendingCollectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 16

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false

        cv.dataSource = self
        cv.delegate = self

        cv.register(
            ProductCell.self,
            forCellWithReuseIdentifier: ProductCell.reuseIdentifier
        )

        return cv
    }()
    
    let newArrivalProducts = [
        Product(image: "img1", name: "bracelet", price: "₹11176"),
        Product(image: "img2", name: "chain", price: "₹14500"),
        Product(image: "img3", name: "ring", price: "₹9800"),
        Product(image: "img1", name: "bracelet", price: "₹11176"),
    ]
    
    lazy var newArrivalCollectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false

        cv.dataSource = self
        cv.delegate = self

        cv.register(
            ProductCell.self,
            forCellWithReuseIdentifier: ProductCell.reuseIdentifier
        )

        return cv
    }()
    
    var currentIndex2 = 0
    var timer2: Timer?
    
    let pageControlStack2 = UIStackView()
    var indicators2: [UIView] = []
    
    lazy var collectionView2 : UICollectionView = {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear

        cv.dataSource = self
        cv.delegate = self

        cv.register(ImageCell.self, forCellWithReuseIdentifier: "cell")

        return cv
    }()
    
    lazy var trendingCollectionView2: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 16

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false

        cv.dataSource = self
        cv.delegate = self

        cv.register(
            ProductCell.self,
            forCellWithReuseIdentifier: ProductCell.reuseIdentifier
        )

        return cv
    }()
    
    var currentIndex3 = 0
    var timer3: Timer?
    
    let pageControlStack3 = UIStackView()
    var indicators3: [UIView] = []
    
    lazy var collectionView3: UICollectionView = {

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear

        cv.dataSource = self
        cv.delegate = self

        cv.register(ImageCell.self, forCellWithReuseIdentifier: "cell")

        return cv
    }()
    
    lazy var trendingCollectionView3: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16

        let cv = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false

        cv.dataSource = self
        cv.delegate = self

        cv.register(
            ProductCell.self,
            forCellWithReuseIdentifier: ProductCell.reuseIdentifier
        )

        return cv
    }()
    
    let testimonials: [Testimonial] = [
        Testimonial(name: "Kaushal Kumar Singh", rating: 5,
                    review: "Great experience at Tansh. Friendly staff, excellent quality, and beautiful selection. Highly recommended!"),
        Testimonial(name: "Priya Sharma", rating: 5,
                    review: "Absolutely loved the collection! The craftsmanship is top-notch and the staff was very helpful throughout."),
        Testimonial(name: "Rahul Mehta", rating: 4,
                    review: "Beautiful jewellery at great prices. Will definitely come back for more. Very satisfied with my purchase!")
    ]

    var testimonialCurrentIndex = 0
    let testimonialPageStack = UIStackView()
    var testimonialIndicators: [UIView] = []

    lazy var testimonialCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.dataSource = self
        cv.delegate = self
        cv.register(TestimonialCell.self, forCellWithReuseIdentifier: TestimonialCell.reuseIdentifier)
        return cv
    }()
    
    let outerVideoCard = UIView()
    
    let bottomNavBar = UIView()

    let homeButton = UIButton(type: .system)
    let categoryButton = UIButton(type: .system)
    let wishlistButton = UIButton(type: .system)
    let profileButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        setUpHeader()
        
        setupBottomNavigationBar()
        
        setupScrollView()
        
        startTimer()
        
        setupIndicators()
        
        setUpCategories()
        
        setUpMetalCards()
        
        setUpOptionCollectionView()
        
        setUpAllProducts()
        
        setUpTrending()
        
        setUpNewArrival()
        
        setupCollectionView2()
        
        startTimer2()
        
        setupIndicators2()
        
        setUpSpecialView()
        
        setupCollectionView3()
        
        startTimer3()
        
        setupIndicators3()
        
        setUpRecentProducts()
        
        setUpTestimonialCards()
        
        setUpWatchVideos()
        
        setUpCertifiedAndFooter()
        
        
        
    }
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        let indexPath = IndexPath(item: 1, section: 0)

        collectionView.scrollToItem(
            at: indexPath,
            at: .centeredHorizontally,
            animated: false
        )

        currentIndex = 1
        
        let indexPath2 = IndexPath(item: 1, section: 0)

        collectionView2.scrollToItem(
            at: indexPath2,
            at: .centeredHorizontally,
            animated: false
        )

        currentIndex2 = 1
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        for (card, gradient) in metalCards {
            gradient.frame = card.bounds
        }
    }
    func setUpHeader(){
        headerView.backgroundColor = headerColor
        
        let leftBarIcon = UIImageView(image: UIImage(systemName: "line.3.horizontal"))
        leftBarIcon.tintColor = .white
        
        let title = UILabel()
        title.text = "tansh"
        title.textColor = .white
        title.font = UIFont(name: "Poppins-Regular", size: 24)
        
        let bellView = UIView()
        bellView.backgroundColor = .white.withAlphaComponent(0.2)
        bellView.layer.cornerRadius = 6
        
        let bellIcon = UIImageView(image: UIImage(systemName: "bell.fill"))
        bellIcon.tintColor = .white
        bellIcon.contentMode = .scaleAspectFit
        bellIcon.clipsToBounds = true

        let favouriteView = UIView()
        favouriteView.backgroundColor = .white.withAlphaComponent(0.2)
        favouriteView.layer.cornerRadius = 6
                
        let favouriteIcon = UIImageView(image: UIImage(systemName: "heart.fill"))
        favouriteIcon.tintColor = .white
        favouriteIcon.contentMode = .scaleAspectFit
        favouriteIcon.clipsToBounds = true
        
        let cartView = UIView()
        cartView.backgroundColor = .white.withAlphaComponent(0.2)
        cartView.layer.cornerRadius = 6
                
        let cartIcon = UIImageView(image: UIImage(systemName: "cart.fill"))
        cartIcon.tintColor = .white
        cartIcon.contentMode = .scaleAspectFit
        cartIcon.clipsToBounds = true

        
        view.addSubview(headerView)
        headerView.addSubview(leftBarIcon)
        headerView.addSubview(title)
        headerView.addSubview(bellView)
        bellView.addSubview(bellIcon)
        headerView.addSubview(favouriteView)
        favouriteView.addSubview(favouriteIcon)
        headerView.addSubview(cartView)
        cartView.addSubview(cartIcon)
        
        headerView.translatesAutoresizingMaskIntoConstraints = false
        leftBarIcon.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        bellView.translatesAutoresizingMaskIntoConstraints = false
        bellIcon.translatesAutoresizingMaskIntoConstraints = false
        favouriteView.translatesAutoresizingMaskIntoConstraints = false
        favouriteIcon.translatesAutoresizingMaskIntoConstraints = false
        cartView.translatesAutoresizingMaskIntoConstraints = false
        cartIcon.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 100),
            
            leftBarIcon.bottomAnchor.constraint(equalTo: headerView.bottomAnchor , constant:-20),
            leftBarIcon.leadingAnchor.constraint(equalTo: headerView.leadingAnchor , constant: 10),
            leftBarIcon.heightAnchor.constraint(equalToConstant: 20),
            leftBarIcon.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: leftBarIcon.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: leftBarIcon.trailingAnchor, constant: 10),
            
            cartView.centerYAnchor.constraint(equalTo: leftBarIcon.centerYAnchor),
            cartView.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -30),
            cartView.heightAnchor.constraint(equalToConstant: 30),
            cartView.widthAnchor.constraint(equalToConstant: 30),
                        
            cartIcon.centerYAnchor.constraint(equalTo: cartView.centerYAnchor),
            cartIcon.centerXAnchor.constraint(equalTo: cartView.centerXAnchor),
            cartIcon.heightAnchor.constraint(equalToConstant: 20),
            cartIcon.widthAnchor.constraint(equalToConstant: 20),
            
            favouriteView.centerYAnchor.constraint(equalTo: leftBarIcon.centerYAnchor),
            favouriteView.trailingAnchor.constraint(equalTo: cartView.leadingAnchor, constant: -10),
            favouriteView.heightAnchor.constraint(equalToConstant: 30),
            favouriteView.widthAnchor.constraint(equalToConstant: 30),
                        
            favouriteIcon.centerYAnchor.constraint(equalTo: favouriteView.centerYAnchor),
            favouriteIcon.centerXAnchor.constraint(equalTo: favouriteView.centerXAnchor),
            favouriteIcon.heightAnchor.constraint(equalToConstant: 20),
            favouriteIcon.widthAnchor.constraint(equalToConstant: 20),
            
            bellView.centerYAnchor.constraint(equalTo: leftBarIcon.centerYAnchor),
            bellView.trailingAnchor.constraint(equalTo: favouriteView.leadingAnchor, constant: -10),
            bellView.heightAnchor.constraint(equalToConstant: 30),
            bellView.widthAnchor.constraint(equalToConstant: 30),
            
            bellIcon.centerYAnchor.constraint(equalTo: bellView.centerYAnchor),
            bellIcon.centerXAnchor.constraint(equalTo: bellView.centerXAnchor),
            bellIcon.heightAnchor.constraint(equalToConstant: 20),
            bellIcon.widthAnchor.constraint(equalToConstant: 20)
        ])
        
    }
    
    func setupScrollView() {

        view.addSubview(scrollView)
        contentView.addSubview(collectionView)
        scrollView.alwaysBounceVertical = false
        scrollView.contentInset.bottom = 80
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: headerView.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomNavBar.topAnchor),

            collectionView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            collectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 220)
        ])
        
        contentView.backgroundColor = .white
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
        ])
    }
    
    func startTimer() {

        timer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in

            // if reached fake last
            if self.currentIndex >= self.images.count - 1 {

                self.currentIndex = 1

                self.collectionView.scrollToItem(
                    at: IndexPath(item: self.currentIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            self.currentIndex += 1

            self.collectionView.scrollToItem(
                at: IndexPath(item: self.currentIndex, section: 0),
                at: .centeredHorizontally,
                animated: true
            )
        }
    }
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {

        if scrollView == collectionView {
            // reached fake last
            if currentIndex == images.count - 1 {

                currentIndex = 1

                collectionView.scrollToItem(
                    at: IndexPath(item: currentIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // reached fake first
            if currentIndex == 0 {

                currentIndex = images.count - 2

                collectionView.scrollToItem(
                    at: IndexPath(item: currentIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators()
        }
        if scrollView == collectionView2 {
            // reached fake last
            if currentIndex2 == images.count - 1 {

                currentIndex2 = 1

                collectionView2.scrollToItem(
                    at: IndexPath(item: currentIndex2, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // reached fake first
            if currentIndex2 == 0 {

                currentIndex2 = images.count - 2

                collectionView2.scrollToItem(
                    at: IndexPath(item: currentIndex2, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators2()
        }
        if scrollView == collectionView3 {
            // reached fake last
            if currentIndex3 == images.count - 1 {

                currentIndex3 = 1

                collectionView3.scrollToItem(
                    at: IndexPath(item: currentIndex3, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // reached fake first
            if currentIndex3 == 0 {

                currentIndex3 = images.count - 2

                collectionView3.scrollToItem(
                    at: IndexPath(item: currentIndex3, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators3()
        }
        if scrollView == testimonialCollectionView {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)
            testimonialCurrentIndex = page
            updateTestimonialIndicators()
        }
    }
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {

        if scrollView == collectionView {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)

            currentIndex = page

            // fake last
            if currentIndex == images.count - 1 {

                currentIndex = 1

                collectionView.scrollToItem(
                    at: IndexPath(item: currentIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // fake first
            if currentIndex == 0 {

                currentIndex = images.count - 2

                collectionView.scrollToItem(
                    at: IndexPath(item: currentIndex, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators()
        }
        if scrollView == collectionView2 {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)

            currentIndex2 = page

            // fake last
            if currentIndex2 == images.count - 1 {

                currentIndex2 = 1

                collectionView2.scrollToItem(
                    at: IndexPath(item: currentIndex2, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // fake first
            if currentIndex2 == 0 {

                currentIndex2 = images.count - 2

                collectionView2.scrollToItem(
                    at: IndexPath(item: currentIndex2, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators2()
        }
        if scrollView == collectionView3 {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)

            currentIndex3 = page

            // fake last
            if currentIndex3 == images.count - 1 {

                currentIndex3 = 1

                collectionView3.scrollToItem(
                    at: IndexPath(item: currentIndex3, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            // fake first
            if currentIndex3 == 0 {

                currentIndex3 = images.count - 2

                collectionView3.scrollToItem(
                    at: IndexPath(item: currentIndex3, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            updateIndicators3()
        }
        if scrollView == testimonialCollectionView {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)
            testimonialCurrentIndex = page
            updateTestimonialIndicators()
        }
    }
    func setupIndicators() {

        pageControlStack.axis = .horizontal
        pageControlStack.spacing = 8
        pageControlStack.alignment = .center
        pageControlStack.distribution = .fill

        contentView.addSubview(pageControlStack)

        pageControlStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            pageControlStack.topAnchor.constraint(equalTo: collectionView.bottomAnchor, constant: 12),
            pageControlStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            pageControlStack.heightAnchor.constraint(equalToConstant: 10)
        ])

        for i in 0..<3 {

            let dot = UIView()

            dot.backgroundColor = .lightGray
            dot.layer.cornerRadius = 5

            dot.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                dot.heightAnchor.constraint(equalToConstant: 10),
                dot.widthAnchor.constraint(equalToConstant: i == 0 ? 30 : 10)
            ])

            pageControlStack.addArrangedSubview(dot)
            indicators.append(dot)
        }
    }
    func updateIndicators() {

        let displayIndex = (currentIndex - 1 + 3) % 3

        for (index, dot) in indicators.enumerated() {

            UIView.animate(withDuration: 0.3) {

                dot.backgroundColor = index == displayIndex
                    ? .purple
                    : .lightGray

                dot.constraints.forEach {

                    if $0.firstAttribute == .width {

                        $0.constant = index == displayIndex ? 30 : 10
                    }
                }

                dot.layoutIfNeeded()
            }
        }
    }
    
    func setUpCategories(){
        let title = UILabel()
        title.text = "Categories"
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        title.textColor = .black
        
        categoryStack.axis = .horizontal
        categoryStack.distribution = .fillEqually
        categoryStack.backgroundColor = .clear
        categoryStack.spacing = 10
        categoryStack.alignment = .top
        
        for category in categories {

            let view = UIView()

            // ── Border ring ──────────────────────────────────────
            let borderView = UIView()
            borderView.backgroundColor = .white
            borderView.layer.cornerRadius = 20          // half of 80
            borderView.layer.borderColor = UIColor.white.cgColor
            borderView.layer.borderWidth = 4
            borderView.layer.shadowColor = UIColor.black.cgColor
            borderView.layer.shadowOpacity = 0.12
            borderView.layer.shadowOffset = CGSize(width: 0, height: 2)
            borderView.layer.shadowRadius = 4

            // ── Image container (sits inside border ring) ─────────
            let imageContainer = UIView()
            imageContainer.backgroundColor = .white
            imageContainer.layer.cornerRadius = 10      // half of 68
            imageContainer.clipsToBounds = true

            let imageView = UIImageView()
            imageView.image = UIImage(named: category.image)
            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true

            let label = UILabel()
            label.text = category.title
            label.textColor = .black
            label.font = UIFont(name: "Poppins-Regular", size: 12)
            label.textAlignment = .center
            label.numberOfLines = 0

            categoryStack.addArrangedSubview(view)

            view.addSubview(borderView)
            borderView.addSubview(imageContainer)
            imageContainer.addSubview(imageView)
            view.addSubview(label)

            view.translatesAutoresizingMaskIntoConstraints = false
            borderView.translatesAutoresizingMaskIntoConstraints = false
            imageContainer.translatesAutoresizingMaskIntoConstraints = false
            imageView.translatesAutoresizingMaskIntoConstraints = false
            label.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([

                // borderView: 80×80, centered at top of cell
                borderView.topAnchor.constraint(equalTo: view.topAnchor),
                borderView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                borderView.widthAnchor.constraint(equalToConstant: 70),
                borderView.heightAnchor.constraint(equalToConstant: 70),

                // imageContainer: 4 pt inset from borderView on all sides
                imageContainer.topAnchor.constraint(equalTo: borderView.topAnchor, constant: 15),
                imageContainer.leadingAnchor.constraint(equalTo: borderView.leadingAnchor, constant: 15),
                imageContainer.trailingAnchor.constraint(equalTo: borderView.trailingAnchor, constant: -15),
                imageContainer.bottomAnchor.constraint(equalTo: borderView.bottomAnchor, constant: -15),

                // imageView fills imageContainer
                imageView.topAnchor.constraint(equalTo: imageContainer.topAnchor),
                imageView.leadingAnchor.constraint(equalTo: imageContainer.leadingAnchor),
                imageView.trailingAnchor.constraint(equalTo: imageContainer.trailingAnchor),
                imageView.bottomAnchor.constraint(equalTo: imageContainer.bottomAnchor),

                // label below the border ring
                label.topAnchor.constraint(equalTo: borderView.bottomAnchor, constant: 8),
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                label.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            ])
        }
        
        let moreView = UIView()

        let moreBorderView = UIView()
        moreBorderView.backgroundColor = headerColor
        moreBorderView.layer.cornerRadius = 20
        moreBorderView.layer.borderColor = UIColor.white.cgColor
        moreBorderView.layer.borderWidth = 4
        moreBorderView.layer.shadowColor = UIColor.black.cgColor
        moreBorderView.layer.shadowOpacity = 0.12
        moreBorderView.layer.shadowOffset = CGSize(width: 0, height: 2)
        moreBorderView.layer.shadowRadius = 4

        let moreContainer = UIView()
        moreContainer.backgroundColor = headerColor
        moreContainer.layer.cornerRadius = 10
        moreContainer.clipsToBounds = true

        let moreIcon = UIImageView(image: UIImage(systemName: "square.grid.2x2"))
        moreIcon.tintColor = .white

        let moreLabel = UILabel()
        moreLabel.text = "More"
        moreLabel.textColor = .black
        moreLabel.font = UIFont(name: "Poppins-Regular", size: 12)
        moreLabel.textAlignment = .center
        moreLabel.numberOfLines = 0

        
        contentView.addSubview(title)
        contentView.addSubview(categoryStack)
        categoryStack.addArrangedSubview(moreView)
        moreView.addSubview(moreBorderView)
        moreBorderView.addSubview(moreContainer)
        moreContainer.addSubview(moreIcon)
        moreView.addSubview(moreLabel)
        
        title.translatesAutoresizingMaskIntoConstraints = false
        categoryStack.translatesAutoresizingMaskIntoConstraints = false
        moreView.translatesAutoresizingMaskIntoConstraints = false
        moreBorderView.translatesAutoresizingMaskIntoConstraints = false
        moreContainer.translatesAutoresizingMaskIntoConstraints = false
        moreIcon.translatesAutoresizingMaskIntoConstraints = false
        moreLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            title.topAnchor.constraint(equalTo: pageControlStack.bottomAnchor, constant: 20),
            title.leadingAnchor.constraint(equalTo: collectionView.leadingAnchor, constant: 15),
            
            categoryStack.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 20),
            categoryStack.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            categoryStack.trailingAnchor.constraint(equalTo: collectionView.trailingAnchor, constant: -20),
            categoryStack.heightAnchor.constraint(equalToConstant: 120),
            
            moreBorderView.topAnchor.constraint(equalTo: moreView.topAnchor),
            moreBorderView.centerXAnchor.constraint(equalTo: moreView.centerXAnchor),
            moreBorderView.widthAnchor.constraint(equalToConstant: 80),
            moreBorderView.heightAnchor.constraint(equalToConstant: 80),

            moreContainer.topAnchor.constraint(equalTo: moreBorderView.topAnchor, constant: 15),
            moreContainer.leadingAnchor.constraint(equalTo: moreBorderView.leadingAnchor, constant: 15),
            moreContainer.trailingAnchor.constraint(equalTo: moreBorderView.trailingAnchor, constant: -15),
            moreContainer.bottomAnchor.constraint(equalTo: moreBorderView.bottomAnchor, constant: -15),

            // imageView fills imageContainer
            moreIcon.topAnchor.constraint(equalTo: moreContainer.topAnchor),
            moreIcon.leadingAnchor.constraint(equalTo: moreContainer.leadingAnchor),
            moreIcon.trailingAnchor.constraint(equalTo: moreContainer.trailingAnchor),
            moreIcon.bottomAnchor.constraint(equalTo: moreContainer.bottomAnchor),

            
            moreLabel.topAnchor.constraint(equalTo: moreBorderView.bottomAnchor, constant: 8),
            moreLabel.centerXAnchor.constraint(equalTo: moreView.centerXAnchor),
            moreLabel.leadingAnchor.constraint(equalTo: moreView.leadingAnchor),
            moreLabel.trailingAnchor.constraint(equalTo: moreView.trailingAnchor)
            
        ])
    }
    
    func setUpMetalCards(){
        let title = UILabel()
        title.text = "Metal Rates"
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        title.textColor = .black
        
        metalStack.axis = .horizontal
        metalStack.distribution = .fillEqually
        metalStack.spacing = 10
        metalStack.layer.cornerRadius = 12
       
        
        let card1 = MetalCardView(subtitle: "24K (999)", amount: "15500.00", dateTime: "Apr 23 2026, 1:37 PM" , colors: [UIColor(red: 255/255, green: 249/255, blue: 222/255, alpha: 1).cgColor, UIColor(red: 255/255, green: 244/255, blue: 189/255, alpha: 1).cgColor])
        
        let card2 = MetalCardView(subtitle: "22K (916)", amount: "14750.00", dateTime: "May 16 2026, 1:34 PM" , colors: [UIColor(red: 222/255, green: 255/255, blue: 231/255, alpha: 1).cgColor, UIColor(red: 209/255, green: 255/255, blue: 189/255, alpha: 1).cgColor])
        
        card1.isUserInteractionEnabled = true
        card2.isUserInteractionEnabled = true

        let tap1 = UITapGestureRecognizer(
            target: self,
            action: #selector(openGoldRates)
        )

        let tap2 = UITapGestureRecognizer(
            target: self,
            action: #selector(openSilverRates)
        )

        card1.addGestureRecognizer(tap1)
        card2.addGestureRecognizer(tap2)
        
        contentView.addSubview(title)
        contentView.addSubview(metalStack)
        metalStack.addArrangedSubview(card1)
        metalStack.addArrangedSubview(card2)
        
        title.translatesAutoresizingMaskIntoConstraints = false
        metalStack.translatesAutoresizingMaskIntoConstraints = false
        card1.translatesAutoresizingMaskIntoConstraints = false
        card2.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            title.topAnchor.constraint(equalTo: categoryStack.bottomAnchor , constant: 10),
            title.leadingAnchor.constraint(equalTo: categoryStack.leadingAnchor),
            
            metalStack.topAnchor.constraint(equalTo: title.bottomAnchor , constant: 10),
            metalStack.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            metalStack.trailingAnchor.constraint(equalTo: categoryStack.trailingAnchor),
            metalStack.heightAnchor.constraint(equalToConstant: 230)
        ])
    }
    @objc func openGoldRates() {
        let vc = MetalDetailsViewController()
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc func openSilverRates() {
        let vc = MetalDetailsViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func setUpOptionCollectionView() {
        
        let title = UILabel()
        title.text = "More Options"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        contentView.addSubview(title)
        contentView.addSubview(optionCollectionView)
        optionCollectionView.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        
        let rows = ceil(Double(options.count) / 2.0)
        let height = rows * 80 + (rows - 1) * 12 + 16  // item + gaps + top inset

        NSLayoutConstraint.activate([
            
            title.topAnchor.constraint(equalTo: metalStack.bottomAnchor, constant: 20),
            title.leadingAnchor.constraint(equalTo: metalStack.leadingAnchor),
            
            optionCollectionView.topAnchor.constraint(equalTo: title.bottomAnchor),
            optionCollectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            optionCollectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            optionCollectionView.heightAnchor.constraint(equalToConstant: CGFloat(height)),
        ])
    }
    
    func setUpAllProducts(){
        box.tintColor = headerColor
        
        let title = UILabel()
        title.text = "All Products"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        let viewLabel = UILabel()
        viewLabel.text = "View All >"
        viewLabel.textColor = headerColor
        viewLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        
        contentView.addSubview(box)
        contentView.addSubview(title)
        contentView.addSubview(viewLabel)
        contentView.addSubview(productCollectionView)

        
        box.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        viewLabel.translatesAutoresizingMaskIntoConstraints = false
        productCollectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            box.topAnchor.constraint(equalTo: optionCollectionView.bottomAnchor, constant: 20),
            box.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            box.heightAnchor.constraint(equalToConstant: 20),
            box.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: box.trailingAnchor, constant: 10),
            
            viewLabel.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            viewLabel.trailingAnchor.constraint(equalTo: metalStack.trailingAnchor),
            
            productCollectionView.topAnchor.constraint(
                    equalTo: box.bottomAnchor,
                    constant: 10
                ),

                productCollectionView.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                ),

                productCollectionView.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor
                ),

                productCollectionView.heightAnchor.constraint(
                    equalToConstant: 300
                ),

            
        ])
    }
    
    func setUpTrending(){
        let box2 = UIImageView(image: UIImage(systemName: "cube.box.fill"))
        box2.tintColor = headerColor
        
        let title = UILabel()
        title.text = "Top Trending"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        let viewLabel = UILabel()
        viewLabel.text = "View All >"
        viewLabel.textColor = headerColor
        viewLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        
        let rows = ceil(Double(trendingProducts.count) / 2.0)
        let trendingHeight = rows * 300 + (rows - 1) * 16
        
        contentView.addSubview(box2)
        contentView.addSubview(title)
        contentView.addSubview(viewLabel)
        contentView.addSubview(trendingCollectionView)

        
        box2.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        viewLabel.translatesAutoresizingMaskIntoConstraints = false
        trendingCollectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            box2.topAnchor.constraint(equalTo: productCollectionView.bottomAnchor, constant: 20),
            box2.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            box2.heightAnchor.constraint(equalToConstant: 20),
            box2.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: box2.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: box2.trailingAnchor, constant: 10),
            
            viewLabel.centerYAnchor.constraint(equalTo: box2.centerYAnchor),
            viewLabel.trailingAnchor.constraint(equalTo: metalStack.trailingAnchor),
            
            trendingCollectionView.topAnchor.constraint(
                    equalTo: box2.bottomAnchor,
                    constant: 10
                ),

            trendingCollectionView.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                ),

            trendingCollectionView.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor
                ),

            trendingCollectionView.heightAnchor.constraint(
                    equalToConstant: CGFloat(trendingHeight)
                ),

            
            
        ])
    }
    
    func setUpNewArrival(){
        let box = UIImageView(image: UIImage(systemName: "cube.box.fill"))
        box.tintColor = headerColor
        
        let title = UILabel()
        title.text = "New Arrival"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        let viewLabel = UILabel()
        viewLabel.text = "View All >"
        viewLabel.textColor = headerColor
        viewLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        
        contentView.addSubview(box)
        contentView.addSubview(title)
        contentView.addSubview(viewLabel)
        contentView.addSubview(newArrivalCollectionView)

        
        box.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        viewLabel.translatesAutoresizingMaskIntoConstraints = false
        newArrivalCollectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            box.topAnchor.constraint(equalTo: trendingCollectionView.bottomAnchor, constant: 20),
            box.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            box.heightAnchor.constraint(equalToConstant: 20),
            box.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: box.trailingAnchor, constant: 10),
            
            viewLabel.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            viewLabel.trailingAnchor.constraint(equalTo: metalStack.trailingAnchor),
            
            newArrivalCollectionView.topAnchor.constraint(
                    equalTo: box.bottomAnchor,
                    constant: 10
                ),

            newArrivalCollectionView.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                ),

            newArrivalCollectionView.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor
                ),

            newArrivalCollectionView.heightAnchor.constraint(
                    equalToConstant: 300
                ),
            

            
        ])
    }
    
    func setupCollectionView2() {

        
        contentView.addSubview(collectionView2)

        collectionView2.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            
            collectionView2.topAnchor.constraint(equalTo: newArrivalCollectionView.bottomAnchor, constant: 20),
            collectionView2.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collectionView2.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collectionView2.heightAnchor.constraint(equalToConstant: 220),
            
        ])
        
    }
    
    func startTimer2() {

        timer2 = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in

            // if reached fake last
            if self.currentIndex2 >= self.images.count - 1 {

                self.currentIndex2 = 1

                self.collectionView2.scrollToItem(
                    at: IndexPath(item: self.currentIndex2, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            self.currentIndex2 += 1

            self.collectionView2.scrollToItem(
                at: IndexPath(item: self.currentIndex2, section: 0),
                at: .centeredHorizontally,
                animated: true
            )
        }
    }
    
    func setupIndicators2() {

        pageControlStack2.axis = .horizontal
        pageControlStack2.spacing = 8
        pageControlStack2.alignment = .center
        pageControlStack2.distribution = .fill

        contentView.addSubview(pageControlStack2)

        pageControlStack2.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            pageControlStack2.topAnchor.constraint(equalTo: collectionView2.bottomAnchor, constant: 12),
            pageControlStack2.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            pageControlStack2.heightAnchor.constraint(equalToConstant: 10),
            
        ])

        for i in 0..<3 {

            let dot = UIView()

            dot.backgroundColor = .lightGray
            dot.layer.cornerRadius = 5

            dot.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                dot.heightAnchor.constraint(equalToConstant: 10),
                dot.widthAnchor.constraint(equalToConstant: i == 0 ? 30 : 10)
            ])

            pageControlStack2.addArrangedSubview(dot)
            indicators2.append(dot)
        }
    }
    func updateIndicators2() {

        let displayIndex = (currentIndex2 - 1 + 3) % 3

        for (index, dot) in indicators2.enumerated() {

            UIView.animate(withDuration: 0.3) {

                dot.backgroundColor = index == displayIndex
                    ? .purple
                    : .lightGray

                dot.constraints.forEach {

                    if $0.firstAttribute == .width {

                        $0.constant = index == displayIndex ? 30 : 10
                    }
                }

                dot.layoutIfNeeded()
            }
        }
    }
    
    func setUpSpecialView() {
        let box = UIImageView(image: UIImage(systemName: "moon.stars.fill"))
        box.tintColor = headerColor
        
        let title = UILabel()
        title.text = "Special Selection"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        let viewLabel = UILabel()
        viewLabel.text = "View All >"
        viewLabel.textColor = headerColor
        viewLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        
        let rows = ceil(Double(trendingProducts.count) / 2.0)
        let trendingHeight = rows * 280 + (rows - 1) * 16
        
        contentView.addSubview(box)
        contentView.addSubview(title)
        contentView.addSubview(viewLabel)
        contentView.addSubview(trendingCollectionView2)

        
        box.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        viewLabel.translatesAutoresizingMaskIntoConstraints = false
        trendingCollectionView2.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            box.topAnchor.constraint(equalTo: pageControlStack2.bottomAnchor, constant: 20),
            box.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            box.heightAnchor.constraint(equalToConstant: 20),
            box.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: box.trailingAnchor, constant: 10),
            
            viewLabel.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            viewLabel.trailingAnchor.constraint(equalTo: metalStack.trailingAnchor),
            
            trendingCollectionView2.topAnchor.constraint(
                    equalTo: box.bottomAnchor,
                    constant: 10
                ),

            trendingCollectionView2.leadingAnchor.constraint(
                    equalTo: optionCollectionView.leadingAnchor,
                ),

            trendingCollectionView2.trailingAnchor.constraint(
                    equalTo: optionCollectionView.trailingAnchor
                ),

            trendingCollectionView2.heightAnchor.constraint(
                    equalToConstant: CGFloat(trendingHeight)
                ),
            
            
            
        ])
    }
    
    func setupCollectionView3() {

        
        contentView.addSubview(collectionView3)

        collectionView3.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            
            collectionView3.topAnchor.constraint(equalTo: trendingCollectionView2.bottomAnchor, constant: 10),
            collectionView3.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collectionView3.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collectionView3.heightAnchor.constraint(equalToConstant: 220),
            
        ])
        
    }
    
    func startTimer3() {

        timer3 = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in

            // if reached fake last
            if self.currentIndex3 >= self.images.count - 1 {

                self.currentIndex3 = 1

                self.collectionView3.scrollToItem(
                    at: IndexPath(item: self.currentIndex3, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }

            self.currentIndex3 += 1

            self.collectionView3.scrollToItem(
                at: IndexPath(item: self.currentIndex3, section: 0),
                at: .centeredHorizontally,
                animated: true
            )
        }
    }
    
    func setupIndicators3() {

        pageControlStack3.axis = .horizontal
        pageControlStack3.spacing = 8
        pageControlStack3.alignment = .center
        pageControlStack3.distribution = .fill

        contentView.addSubview(pageControlStack3)

        pageControlStack3.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            pageControlStack3.topAnchor.constraint(equalTo: collectionView3.bottomAnchor, constant: 12),
            pageControlStack3.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            pageControlStack3.heightAnchor.constraint(equalToConstant: 10),
            
            
        ])

        for i in 0..<3 {

            let dot = UIView()

            dot.backgroundColor = .lightGray
            dot.layer.cornerRadius = 5

            dot.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                dot.heightAnchor.constraint(equalToConstant: 10),
                dot.widthAnchor.constraint(equalToConstant: i == 0 ? 30 : 10)
            ])

            pageControlStack3.addArrangedSubview(dot)
            indicators3.append(dot)
        }
    }
    func updateIndicators3() {

        let displayIndex = (currentIndex3 - 1 + 3) % 3

        for (index, dot) in indicators3.enumerated() {

            UIView.animate(withDuration: 0.3) {

                dot.backgroundColor = index == displayIndex
                    ? .purple
                    : .lightGray

                dot.constraints.forEach {

                    if $0.firstAttribute == .width {

                        $0.constant = index == displayIndex ? 30 : 10
                    }
                }

                dot.layoutIfNeeded()
            }
        }
    }
    
    func setUpRecentProducts(){
        let box = UIImageView(image: UIImage(systemName: "moon.stars.fill"))
        box.tintColor = headerColor
        
        let title = UILabel()
        title.text = "Recently Viewed"
        title.textColor = .black
        title.font = UIFont(name: "Poppins-Bold", size: 16)
        
        let viewLabel = UILabel()
        viewLabel.text = "View All >"
        viewLabel.textColor = headerColor
        viewLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        
        contentView.addSubview(box)
        contentView.addSubview(title)
        contentView.addSubview(viewLabel)
        contentView.addSubview(trendingCollectionView3)
        
        box.translatesAutoresizingMaskIntoConstraints = false
        title.translatesAutoresizingMaskIntoConstraints = false
        viewLabel.translatesAutoresizingMaskIntoConstraints = false
        trendingCollectionView3.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            box.topAnchor.constraint(equalTo: pageControlStack3.bottomAnchor, constant: 20),
            box.leadingAnchor.constraint(equalTo: contentView.leadingAnchor , constant: 10),
            box.heightAnchor.constraint(equalToConstant: 20),
            box.widthAnchor.constraint(equalToConstant: 20),
            
            title.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            title.leadingAnchor.constraint(equalTo: box.trailingAnchor, constant: 10),
            
            viewLabel.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            viewLabel.trailingAnchor.constraint(equalTo: metalStack.trailingAnchor),
            
            trendingCollectionView3.topAnchor.constraint(
                    equalTo: box.bottomAnchor,
                    constant: 10
                ),

            trendingCollectionView3.leadingAnchor.constraint(
                    equalTo: contentView.leadingAnchor,
                ),

            trendingCollectionView3.trailingAnchor.constraint(
                    equalTo: contentView.trailingAnchor
                ),

            trendingCollectionView3.heightAnchor.constraint(
                    equalToConstant: 300
                ),
           
            
        ])
    }
    
    func setUpTestimonialCards() {
        
        let testimonialsTitleLabel = UILabel()
        testimonialsTitleLabel.text = "#Customer Testimonials"
            testimonialsTitleLabel.font = UIFont(name: "Poppins-Bold", size: 16)
            testimonialsTitleLabel.textColor = headerColor
            testimonialsTitleLabel.textAlignment = .center
        // Collection view
        contentView.addSubview(testimonialCollectionView)
        testimonialCollectionView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(testimonialsTitleLabel)
            testimonialsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
            
        // Page indicators
        testimonialPageStack.axis = .horizontal
        testimonialPageStack.spacing = 8
        testimonialPageStack.alignment = .center
        testimonialPageStack.distribution = .fill
        contentView.addSubview(testimonialPageStack)
        testimonialPageStack.translatesAutoresizingMaskIntoConstraints = false

        // Find the testimonials title label anchor — constrain below it
        // (assumes setUpTestimonials adds the title anchored to trendingCollectionView3)
        NSLayoutConstraint.activate([
            testimonialsTitleLabel.topAnchor.constraint(equalTo: trendingCollectionView3.bottomAnchor, constant: 20),
            testimonialsTitleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                
            
            testimonialCollectionView.topAnchor.constraint(
                equalTo: trendingCollectionView3.bottomAnchor, constant: 60),
            testimonialCollectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            testimonialCollectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            testimonialCollectionView.heightAnchor.constraint(equalToConstant: 340),
            
            testimonialPageStack.topAnchor.constraint(
                equalTo: testimonialCollectionView.bottomAnchor, constant: 12),
            testimonialPageStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            testimonialPageStack.heightAnchor.constraint(equalToConstant: 10),
            
        ])
        
        // Build dots
        for i in 0..<testimonials.count {
            let dot = UIView()
            dot.backgroundColor = i == 0 ? UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1) : .lightGray
            dot.layer.cornerRadius = 5
            dot.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                dot.heightAnchor.constraint(equalToConstant: 10),
                dot.widthAnchor.constraint(equalToConstant: i == 0 ? 30 : 10)
            ])
            testimonialPageStack.addArrangedSubview(dot)
            testimonialIndicators.append(dot)
        }
    }

    func updateTestimonialIndicators() {
        let purple = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)
        for (index, dot) in testimonialIndicators.enumerated() {
            UIView.animate(withDuration: 0.3) {
                dot.backgroundColor = index == self.testimonialCurrentIndex ? purple : .lightGray
                dot.constraints.forEach {
                    if $0.firstAttribute == .width {
                        $0.constant = index == self.testimonialCurrentIndex ? 30 : 10
                    }
                }
                dot.layoutIfNeeded()
            }
        }
    }
    
    func setUpWatchVideos() {
        // Outer card
        outerVideoCard.backgroundColor = UIColor(red: 255/255, green: 240/255, blue: 245/255, alpha: 1)
        // ... rest stays same, just use outerVideoCard instead of outerVideoCard everywhere in that function        outerVideoCard.backgroundColor = UIColor(red: 255/255, green: 240/255, blue: 245/255, alpha: 1)
        outerVideoCard.layer.cornerRadius = 16
        outerVideoCard.layer.borderColor = UIColor(red: 255/255, green: 200/255, blue: 220/255, alpha: 1).cgColor
        outerVideoCard.layer.borderWidth = 1.5

        // YouTube icon background
        let ytIconBg = UIView()
        ytIconBg.backgroundColor = UIColor(red: 255/255, green: 220/255, blue: 230/255, alpha: 1)
        ytIconBg.layer.cornerRadius = 8

        let ytIcon = UIImageView(image: UIImage(systemName: "play.rectangle.fill"))
        ytIcon.tintColor = .red
        ytIcon.contentMode = .scaleAspectFit

        // Title
        let watchTitle = UILabel()
        watchTitle.text = "Watch Our Videos"
        watchTitle.font = UIFont(name: "Poppins-Bold", size: 16) ?? UIFont.boldSystemFont(ofSize: 16)
        watchTitle.textColor = .black

        // Video thumbnail container
        let videoContainer = UIView()
        videoContainer.backgroundColor = .black
        videoContainer.layer.cornerRadius = 12
        videoContainer.clipsToBounds = true

        // Thumbnail image (dark background)
        let thumbnailView = UIImageView()
        thumbnailView.backgroundColor = UIColor(red: 15/255, green: 15/255, blue: 30/255, alpha: 1)
        thumbnailView.contentMode = .scaleAspectFill
        thumbnailView.clipsToBounds = true

        // Play button circle
        let playCircle = UIView()
        playCircle.backgroundColor = .red
        playCircle.layer.cornerRadius = 35

        let playIcon = UIImageView(image: UIImage(systemName: "play.fill"))
        playIcon.tintColor = .white
        playIcon.contentMode = .scaleAspectFit

        // Video title overlay
        let videoTitle = UILabel()
        videoTitle.text = "Jewelflix Demo"
        videoTitle.font = UIFont(name: "Poppins-Bold", size: 16) ?? UIFont.boldSystemFont(ofSize: 16)
        videoTitle.textColor = .white
        videoTitle.textAlignment = .center

        let videoSubtitle = UILabel()
        videoSubtitle.text = "Subscribe for latest designs"
        videoSubtitle.font = UIFont(name: "Poppins-Regular", size: 12) ?? UIFont.systemFont(ofSize: 12)
        videoSubtitle.textColor = UIColor.white.withAlphaComponent(0.8)
        videoSubtitle.textAlignment = .center

        // Add views
        contentView.addSubview(outerVideoCard)
        outerVideoCard.addSubview(ytIconBg)
        ytIconBg.addSubview(ytIcon)
        outerVideoCard.addSubview(watchTitle)
        outerVideoCard.addSubview(videoContainer)
        videoContainer.addSubview(thumbnailView)
        videoContainer.addSubview(playCircle)
        playCircle.addSubview(playIcon)
        videoContainer.addSubview(videoTitle)
        videoContainer.addSubview(videoSubtitle)

        [outerVideoCard, ytIconBg, ytIcon, watchTitle, videoContainer,
         thumbnailView, playCircle, playIcon, videoTitle, videoSubtitle].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            outerVideoCard.topAnchor.constraint(equalTo: testimonialPageStack.bottomAnchor, constant: 30),
            outerVideoCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            outerVideoCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            ytIconBg.topAnchor.constraint(equalTo: outerVideoCard.topAnchor, constant: 16),
            ytIconBg.leadingAnchor.constraint(equalTo: outerVideoCard.leadingAnchor, constant: 16),
            ytIconBg.widthAnchor.constraint(equalToConstant: 36),
            ytIconBg.heightAnchor.constraint(equalToConstant: 36),

            ytIcon.centerXAnchor.constraint(equalTo: ytIconBg.centerXAnchor),
            ytIcon.centerYAnchor.constraint(equalTo: ytIconBg.centerYAnchor),
            ytIcon.widthAnchor.constraint(equalToConstant: 22),
            ytIcon.heightAnchor.constraint(equalToConstant: 22),

            watchTitle.centerYAnchor.constraint(equalTo: ytIconBg.centerYAnchor),
            watchTitle.leadingAnchor.constraint(equalTo: ytIconBg.trailingAnchor, constant: 12),

            videoContainer.topAnchor.constraint(equalTo: ytIconBg.bottomAnchor, constant: 14),
            videoContainer.leadingAnchor.constraint(equalTo: outerVideoCard.leadingAnchor, constant: 12),
            videoContainer.trailingAnchor.constraint(equalTo: outerVideoCard.trailingAnchor, constant: -12),
            videoContainer.heightAnchor.constraint(equalToConstant: 200),
            videoContainer.bottomAnchor.constraint(equalTo: outerVideoCard.bottomAnchor, constant: -12),

            thumbnailView.topAnchor.constraint(equalTo: videoContainer.topAnchor),
            thumbnailView.leadingAnchor.constraint(equalTo: videoContainer.leadingAnchor),
            thumbnailView.trailingAnchor.constraint(equalTo: videoContainer.trailingAnchor),
            thumbnailView.bottomAnchor.constraint(equalTo: videoContainer.bottomAnchor),

            playCircle.centerXAnchor.constraint(equalTo: videoContainer.centerXAnchor),
            playCircle.centerYAnchor.constraint(equalTo: videoContainer.centerYAnchor, constant: -20),
            playCircle.widthAnchor.constraint(equalToConstant: 70),
            playCircle.heightAnchor.constraint(equalToConstant: 70),

            playIcon.centerXAnchor.constraint(equalTo: playCircle.centerXAnchor),
            playIcon.centerYAnchor.constraint(equalTo: playCircle.centerYAnchor),
            playIcon.widthAnchor.constraint(equalToConstant: 28),
            playIcon.heightAnchor.constraint(equalToConstant: 28),

            videoTitle.topAnchor.constraint(equalTo: playCircle.bottomAnchor, constant: 10),
            videoTitle.centerXAnchor.constraint(equalTo: videoContainer.centerXAnchor),
            videoTitle.leadingAnchor.constraint(equalTo: videoContainer.leadingAnchor, constant: 8),
            videoTitle.trailingAnchor.constraint(equalTo: videoContainer.trailingAnchor, constant: -8),

            videoSubtitle.topAnchor.constraint(equalTo: videoTitle.bottomAnchor, constant: 4),
            videoSubtitle.centerXAnchor.constraint(equalTo: videoContainer.centerXAnchor),
        ])

        // Make tappable to open YouTube
        let tap = UITapGestureRecognizer(target: self, action: #selector(openYouTube))
        videoContainer.isUserInteractionEnabled = true
        videoContainer.addGestureRecognizer(tap)
    }

    @objc func openYouTube() {
        // Replace with your actual YouTube channel/video URL
        if let url = URL(string: "https://www.youtube.com/@JewelFlix") {
            UIApplication.shared.open(url)
        }
    }

    func setUpCertifiedAndFooter() {
        // ── Certified card ──────────────────────────────────
        let certCard = UIView()
        certCard.backgroundColor = .white
        certCard.layer.cornerRadius = 16
        certCard.layer.shadowColor = UIColor.black.cgColor
        certCard.layer.shadowOpacity = 0.06
        certCard.layer.shadowOffset = CGSize(width: 0, height: 2)
        certCard.layer.shadowRadius = 8

        let badgeBg = UIView()
        badgeBg.backgroundColor = UIColor(red: 234/255, green: 234/255, blue: 255/255, alpha: 1)
        badgeBg.layer.cornerRadius = 12

        let badgeIcon = UIImageView(image: UIImage(systemName: "checkmark.seal.fill"))
        badgeIcon.tintColor = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)
        badgeIcon.contentMode = .scaleAspectFit

        let certTitle = UILabel()
        certTitle.text = "100% Certified Jewellery"
        certTitle.font = UIFont(name: "Poppins-Bold", size: 15) ?? UIFont.boldSystemFont(ofSize: 15)
        certTitle.textColor = .black

        let certDesc = UILabel()
        certDesc.text = "Every piece is quality-checked & authenticated by Bureau of Indian Standards (BIS)."
        certDesc.font = UIFont(name: "Poppins-Regular", size: 13) ?? UIFont.systemFont(ofSize: 13)
        certDesc.textColor = UIColor(white: 0.4, alpha: 1)
        certDesc.numberOfLines = 0

        // ── Footer ───────────────────────────────────────────
        let devLabel = UILabel()
        devLabel.text = "Developed by"
        devLabel.font = UIFont(name: "Poppins-Regular", size: 13) ?? UIFont.systemFont(ofSize: 13)
        devLabel.textColor = UIColor(white: 0.55, alpha: 1)
        devLabel.textAlignment = .center

        let devCircle = UIView()
        devCircle.backgroundColor = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)
        devCircle.layer.cornerRadius = 18

        let devInitial = UILabel()
        devInitial.text = "J"
        devInitial.textColor = .white
        devInitial.font = UIFont(name: "Poppins-Bold", size: 16) ?? UIFont.boldSystemFont(ofSize: 16)
        devInitial.textAlignment = .center

        let devName = UILabel()
        devName.text = "JewelFlix"
        devName.font = UIFont(name: "Poppins-Bold", size: 16) ?? UIFont.boldSystemFont(ofSize: 16)
        devName.textColor = UIColor(red: 97/255, green: 21/255, blue: 140/255, alpha: 1)

        let devStack = UIStackView(arrangedSubviews: [devCircle, devName])
        devStack.axis = .horizontal
        devStack.spacing = 10
        devStack.alignment = .center

        // Add all
        contentView.addSubview(certCard)
        certCard.addSubview(badgeBg)
        badgeBg.addSubview(badgeIcon)
        certCard.addSubview(certTitle)
        certCard.addSubview(certDesc)
        contentView.addSubview(devLabel)
        contentView.addSubview(devStack)
        devCircle.addSubview(devInitial)

        [certCard, badgeBg, badgeIcon, certTitle, certDesc,
         devLabel, devStack, devCircle, devInitial, devName].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        // Find outerVideoCard — easiest to store it as a property, or use tag
        // For now anchor to a stored reference; add `var videoCard = UIView()` as property
        // and assign outerVideoCard to it in setUpWatchVideos, then use it here.
        // Alternatively just re-use the testimonialCollectionView + offset:

        NSLayoutConstraint.activate([
            certCard.topAnchor.constraint(equalTo: outerVideoCard.bottomAnchor, constant: 20),
            certCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            certCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            badgeBg.topAnchor.constraint(equalTo: certCard.topAnchor, constant: 16),
            badgeBg.leadingAnchor.constraint(equalTo: certCard.leadingAnchor, constant: 16),
            badgeBg.widthAnchor.constraint(equalToConstant: 56),
            badgeBg.heightAnchor.constraint(equalToConstant: 56),
            badgeBg.bottomAnchor.constraint(lessThanOrEqualTo: certCard.bottomAnchor, constant: -16),

            badgeIcon.centerXAnchor.constraint(equalTo: badgeBg.centerXAnchor),
            badgeIcon.centerYAnchor.constraint(equalTo: badgeBg.centerYAnchor),
            badgeIcon.widthAnchor.constraint(equalToConstant: 32),
            badgeIcon.heightAnchor.constraint(equalToConstant: 32),

            certTitle.topAnchor.constraint(equalTo: certCard.topAnchor, constant: 16),
            certTitle.leadingAnchor.constraint(equalTo: badgeBg.trailingAnchor, constant: 14),
            certTitle.trailingAnchor.constraint(equalTo: certCard.trailingAnchor, constant: -12),

            certDesc.topAnchor.constraint(equalTo: certTitle.bottomAnchor, constant: 6),
            certDesc.leadingAnchor.constraint(equalTo: badgeBg.trailingAnchor, constant: 14),
            certDesc.trailingAnchor.constraint(equalTo: certCard.trailingAnchor, constant: -12),
            certDesc.bottomAnchor.constraint(equalTo: certCard.bottomAnchor, constant: -16),

            devLabel.topAnchor.constraint(equalTo: certCard.bottomAnchor, constant: 28),
            devLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            devStack.topAnchor.constraint(equalTo: devLabel.bottomAnchor, constant: 10),
            devStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            devStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),

            devCircle.widthAnchor.constraint(equalToConstant: 36),
            devCircle.heightAnchor.constraint(equalToConstant: 36),

            devInitial.centerXAnchor.constraint(equalTo: devCircle.centerXAnchor),
            devInitial.centerYAnchor.constraint(equalTo: devCircle.centerYAnchor),
        ])
    }
    
    func setupBottomNavigationBar() {

        bottomNavBar.backgroundColor = .white
        

        view.addSubview(bottomNavBar)

        let stack = UIStackView(arrangedSubviews: [
            createNavItem(
                button: homeButton,
                image: "house.fill",
                title: "Home"
            ),
            createNavItem(
                button: categoryButton,
                image: "magnifyingglass",
                title: "Search"
            ),
            createNavItem(
                button: wishlistButton,
                image: "message",
                title: "Chat"
            ),
            createNavItem(
                button: profileButton,
                image: "person.fill",
                title: "Profile"
            )
        ])

        stack.axis = .horizontal
        stack.distribution = .fillEqually

        bottomNavBar.addSubview(stack)

        bottomNavBar.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            bottomNavBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomNavBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomNavBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bottomNavBar.heightAnchor.constraint(equalToConstant: 70),

            stack.topAnchor.constraint(equalTo: bottomNavBar.topAnchor),
            stack.leadingAnchor.constraint(equalTo: bottomNavBar.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: bottomNavBar.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomNavBar.bottomAnchor)
        ])
    }
    
    func createNavItem(
        button: UIButton,
        image: String,
        title: String
    ) -> UIView {

        let container = UIView()

        let icon = UIImageView(image: UIImage(systemName: image))
        icon.tintColor = headerColor

        let label = UILabel()
        label.text = title
        label.font = .systemFont(ofSize: 11)
        label.textAlignment = .center

        container.addSubview(icon)
        container.addSubview(label)

        icon.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            icon.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            icon.topAnchor.constraint(equalTo: container.topAnchor, constant: 10),
            icon.heightAnchor.constraint(equalToConstant: 22),
            icon.widthAnchor.constraint(equalToConstant: 22),

            label.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 4),
            label.centerXAnchor.constraint(equalTo: container.centerXAnchor)
        ])

        return container
    }
}






