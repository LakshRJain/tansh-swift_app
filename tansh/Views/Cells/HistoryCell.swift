import UIKit

class HistoryCell: UITableViewCell {

    static let identifier = "HistoryCell"

    let arrowLabel = UILabel()

    let dateLabel = UILabel()

    let priceLabel = UILabel()

    let subtitleLabel = UILabel()

    let changeLabel = UILabel()

    private let separatorLine = UIView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {

        backgroundColor = .black
        contentView.backgroundColor = .black

        arrowLabel.contentMode = .scaleAspectFit

        dateLabel.font = .systemFont(ofSize: 16, weight: .medium)
        dateLabel.textColor = .white

        priceLabel.font = .systemFont(ofSize: 16, weight: .medium)
        priceLabel.textColor = .white
        priceLabel.textAlignment = .right

        subtitleLabel.font = .systemFont(ofSize: 12)
        subtitleLabel.textColor = .lightGray

        changeLabel.font = .systemFont(ofSize: 14, weight: .medium)
        changeLabel.textAlignment = .right

        separatorLine.backgroundColor = .darkGray

        [
            arrowLabel,
            dateLabel,
            priceLabel,
            subtitleLabel,
            changeLabel,
            separatorLine
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        NSLayoutConstraint.activate([

            arrowLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            arrowLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            arrowLabel.widthAnchor.constraint(equalToConstant: 20),
            arrowLabel.heightAnchor.constraint(equalToConstant: 20),

            dateLabel.leadingAnchor.constraint(equalTo: arrowLabel.trailingAnchor, constant: 12),
            dateLabel.centerYAnchor.constraint(equalTo: arrowLabel.centerYAnchor),

            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            priceLabel.centerYAnchor.constraint(equalTo: arrowLabel.centerYAnchor),

            subtitleLabel.leadingAnchor.constraint(equalTo: dateLabel.leadingAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 10),

            changeLabel.trailingAnchor.constraint(equalTo: priceLabel.trailingAnchor),
            changeLabel.centerYAnchor.constraint(equalTo: subtitleLabel.centerYAnchor),

            separatorLine.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            separatorLine.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 0.5),

            contentView.heightAnchor.constraint(equalToConstant: 80)
        ])
    }

    func configure(
        date: String,
        price: String,
        change: String,
        isPositive: Bool
    ) {

        dateLabel.text = date
        priceLabel.text = price
        changeLabel.text = change

        if change == "₹0" {

            subtitleLabel.text = "No Price Change"

            arrowLabel.isHidden = true

            changeLabel.textColor = .white

        } else {

            subtitleLabel.text = isPositive ?
            "Price Increased by" :
            "Price Decreased by"

            let symbol = isPositive ? "▲" : "▼"
               changeLabel.text = "\(symbol) \(change)"
               changeLabel.textColor = isPositive ? .systemGreen : .systemRed
            
            arrowLabel.text =  isPositive ? "▲" : "▼"
            arrowLabel.textColor = isPositive ? .systemGreen : .systemRed
            
            
        }
    }
}
