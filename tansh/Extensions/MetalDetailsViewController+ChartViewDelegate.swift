//
//  MetalDetailsViewController+ChartViewDelegate.swift
//  tansh
//
//  Created by Laksh on 02/06/26.
//

import UIKit
import DGCharts


extension MetalDetailsViewController: ChartViewDelegate {

    func chartValueSelected(_ chartView: ChartViewBase, entry: ChartDataEntry, highlight: Highlight) {
        let index = Int(entry.x)
        let dateText = (index >= 0 && index < currentLabels.count) ? currentLabels[index] : ""
        chartInfoPriceLabel.text = "₹\(Int(entry.y)) " + dateText
    }

    func chartValueNothingSelected(_ chartView: ChartViewBase) {
        let points = pricePoints(for: selectedPeriod)
        chartInfoPriceLabel.text = "₹\(Int(points.last?.price ?? 0))"+(currentLabels.last ?? "" )
    }
}

