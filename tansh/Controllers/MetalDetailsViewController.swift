import UIKit
import DGCharts

class DateAxisFormatter: AxisValueFormatter {
    private let labels: [String]
    init(labels: [String]) { self.labels = labels }
    func stringForValue(_ value: Double, axis: AxisBase?) -> String {
        let index = Int(value)
        guard index >= 0, index < labels.count else { return "" }
        return labels[index]
    }
}

class CrosshairMarker: MarkerView {
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        label.font = .systemFont(ofSize: 10, weight: .semibold)
        label.textColor = .white
        label.backgroundColor = UIColor(white: 0.2, alpha: 0.9)
        label.layer.cornerRadius = 4
        label.clipsToBounds = true
        label.textAlignment = .center
        addSubview(label)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func refreshContent(entry: ChartDataEntry, highlight: Highlight) {
        label.text = "  ₹\(Int(entry.y))  "
        label.sizeToFit()
        self.frame.size = CGSize(width: label.frame.width + 8, height: label.frame.height + 4)
        label.frame = bounds
        setNeedsLayout()
    }

    override func offsetForDrawing(atPoint point: CGPoint) -> CGPoint {
        var offset = CGPoint(x: -frame.width / 2, y: -frame.height - 6)
        guard let chart = chartView else { return offset }
        let w = chart.bounds.width
        if point.x + offset.x < 0 { offset.x = -point.x + 4 }
        if point.x + offset.x + frame.width > w { offset.x = w - point.x - frame.width - 4 }
        return offset
    }
}

class MetalDetailsViewController: UIViewController {

    private let chartInfoView = UIView()
    let chartInfoPriceLabel = UILabel()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let periodStackView = UIStackView()
    private let chartView = LineChartView()
    private let historyTitleLabel = UILabel()
    private let tableView = UITableView()

    private let periods = ["1W", "1M", "6M", "1Y", "ALL"]
    var selectedPeriod = 2
    var currentLabels: [String] = []
    private var tableViewHeightConstraint: NSLayoutConstraint?

    private var allPricePoints: [PricePoint] = {
        let calendar = Calendar.current
        let today = Date()
        let totalDays = 365 * 5
        let startDate = calendar.date(byAdding: .day, value: -totalDays, to: today)!

        var points: [PricePoint] = []
        var price = 8000.0

        for day in 0...totalDays {
            guard let date = calendar.date(byAdding: .day, value: day, to: startDate) else { continue }
            price += Double.random(in: -80...120)
            price = max(7500, price)
            points.append(PricePoint(date: date, price: price))
        }

        points[points.count - 1] = PricePoint(date: today, price: 14895)
        return points
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupPeriodButtons()
        setupChart()

        tableView.register(HistoryCell.self, forCellReuseIdentifier: HistoryCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .black
        tableView.separatorStyle = .none
        tableView.isScrollEnabled = false
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.layoutIfNeeded()
        tableViewHeightConstraint?.constant = tableView.contentSize.height
        contentView.layoutIfNeeded()
        scrollView.contentSize = contentView.frame.size
    }

    private func setupView() {
        view.backgroundColor = .black
        title = "Gold 22K (916) Rate Chart"

        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 17, weight: .semibold)
        ]
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
        navigationController?.navigationBar.tintColor = .black

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])

        [periodStackView, chartInfoView, chartView, historyTitleLabel, tableView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        historyTitleLabel.text = "History"
        historyTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        historyTitleLabel.textColor = .white

        let tableHeightConstraint = tableView.heightAnchor.constraint(equalToConstant: 400)
        tableHeightConstraint.priority = .defaultHigh
        tableViewHeightConstraint = tableHeightConstraint

        chartInfoView.backgroundColor = .clear

        chartInfoPriceLabel.font = .systemFont(ofSize: 20, weight: .bold)
        chartInfoPriceLabel.textColor = .white
        chartInfoPriceLabel.translatesAutoresizingMaskIntoConstraints = false
        
       
        
        chartInfoView.addSubview(chartInfoPriceLabel)

        NSLayoutConstraint.activate([
            chartInfoPriceLabel.topAnchor.constraint(equalTo: chartInfoView.topAnchor),
            chartInfoPriceLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            periodStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            periodStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            periodStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            periodStackView.heightAnchor.constraint(equalToConstant: 32),

            chartInfoView.topAnchor.constraint(equalTo: periodStackView.bottomAnchor, constant: 10),
            chartInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            chartInfoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            chartInfoView.heightAnchor.constraint(equalToConstant: 44),

            chartView.topAnchor.constraint(equalTo: chartInfoView.bottomAnchor, constant: 16),
            chartView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            chartView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            chartView.heightAnchor.constraint(equalToConstant: 220),

            historyTitleLabel.topAnchor.constraint(equalTo: chartView.bottomAnchor, constant: 14),
            historyTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),

            tableView.topAnchor.constraint(equalTo: historyTitleLabel.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            tableHeightConstraint,
        ])
    }

    private func setupPeriodButtons() {
        periodStackView.axis = .horizontal
        periodStackView.spacing = 8
        periodStackView.distribution = .fillEqually

        for (index, title) in periods.enumerated() {
            let button = UIButton(type: .system)
            button.tag = index
            button.setTitle(title, for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 13, weight: .semibold)
            button.layer.cornerRadius = 16
            button.addTarget(self, action: #selector(periodTapped(_:)), for: .touchUpInside)
            periodStackView.addArrangedSubview(button)
        }
        updateSelectedButton()
    }

    private func setupChart() {
        chartView.backgroundColor = .black
        chartView.chartDescription.enabled = false
        chartView.legend.enabled = false
        chartView.dragEnabled = true
        chartView.pinchZoomEnabled = false
        chartView.doubleTapToZoomEnabled = false
        chartView.highlightPerTapEnabled = true
        chartView.highlightPerDragEnabled = true

        chartView.leftAxis.enabled = false
        chartView.rightAxis.enabled = true
        chartView.rightAxis.labelTextColor = .lightGray
        chartView.rightAxis.labelFont = .systemFont(ofSize: 10)
        chartView.rightAxis.axisLineColor = .darkGray
        chartView.rightAxis.gridColor = .clear

        chartView.xAxis.labelPosition = .bottom
        chartView.xAxis.labelTextColor = .lightGray
        chartView.xAxis.labelFont = .systemFont(ofSize: 10)
        chartView.xAxis.gridColor = .clear
        chartView.xAxis.axisLineColor = .clear

        let marker = CrosshairMarker(frame: .zero)
        marker.chartView = chartView
        chartView.marker = marker
        chartView.delegate = self

        chartView.animate(xAxisDuration: 0.6)
        updateChartForPeriod(selectedPeriod)
    }

    @objc private func periodTapped(_ sender: UIButton) {
        selectedPeriod = sender.tag
        updateSelectedButton()
        updateChartForPeriod(sender.tag)
    }

    private func updateSelectedButton() {
        for case let button as UIButton in periodStackView.arrangedSubviews {
            if button.tag == selectedPeriod {
                button.backgroundColor = UIColor(white: 0.25, alpha: 1)
                button.setTitleColor(.white, for: .normal)
            } else {
                button.backgroundColor = .clear
                button.setTitleColor(.lightGray, for: .normal)
            }
        }
    }

    func pricePoints(for period: Int, maxPoints: Int = 30) -> [PricePoint] {
        let calendar = Calendar.current
        let today = Date()

        let startDate: Date
        switch period {
        case 0:  startDate = calendar.date(byAdding: .day,   value: -7,  to: today)!
        case 1:  startDate = calendar.date(byAdding: .month, value: -1,  to: today)!
        case 2:  startDate = calendar.date(byAdding: .month, value: -6,  to: today)!
        case 3:  startDate = calendar.date(byAdding: .year,  value: -1,  to: today)!
        default: startDate = calendar.date(byAdding: .year,  value: -5,  to: today)!
        }

        let filtered = allPricePoints.filter { $0.date >= startDate }
        guard filtered.count > maxPoints else { return filtered }

        let step = Double(filtered.count - 1) / Double(maxPoints - 1)
        return (0..<maxPoints).map { i in
            let index = min(Int((Double(i) * step).rounded()), filtered.count - 1)
            return filtered[index]
        }
    }

    private func updateChartForPeriod(_ index: Int) {
        let points = pricePoints(for: index)
        let formatter = dateFormatter(for: index)
        let entries = points.enumerated().map { ChartDataEntry(x: Double($0.offset), y: $0.element.price) }
        let labels  = points.map { formatter.string(from: $0.date) }

        let dataSet = LineChartDataSet(entries: entries)
        dataSet.colors = [.systemGreen]
        dataSet.lineWidth = 2
        dataSet.drawCirclesEnabled = false
        dataSet.drawValuesEnabled = false
        dataSet.drawFilledEnabled = true
        dataSet.fillColor = .systemGreen
        dataSet.fillAlpha = 0.18
        dataSet.highlightColor = UIColor.white.withAlphaComponent(0.6)
        dataSet.highlightLineWidth = 1
        dataSet.highlightLineDashLengths = [4, 2]
        dataSet.drawHorizontalHighlightIndicatorEnabled = true
        dataSet.drawVerticalHighlightIndicatorEnabled = true

        chartView.data = LineChartData(dataSet: dataSet)
        chartView.xAxis.valueFormatter = DateAxisFormatter(labels: labels)
        chartView.notifyDataSetChanged()

        currentLabels = labels

        if let last = points.last {
            chartInfoPriceLabel.text = ( labels.last ?? "" )+" ₹\(Int(last.price))"
        }
    }

    private func dateFormatter(for period: Int) -> DateFormatter {
        let f = DateFormatter()
        f.dateFormat = period < 3 ? "d MMM" : "MMM yy"
        return f
    }
}

// MARK: - UITableViewDelegate, UITableViewDataSource

extension MetalDetailsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return history.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = history[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: HistoryCell.identifier, for: indexPath) as! HistoryCell
        cell.configure(date: item.date, price: item.price, change: item.change, isPositive: item.isPositive)
        return cell
    }
}
