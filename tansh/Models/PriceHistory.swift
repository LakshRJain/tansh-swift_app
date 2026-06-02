//
//  PriceHistory.swift
//  tansh
//
//  Created by Laksh on 01/06/26.
//

struct PriceHistory {

    let date: String
    let price: String
    let change: String
    let isPositive: Bool
}

let history = [

    PriceHistory(
        date: "30 May 2026",
        price: "₹14895.00",
        change: "+₹295",
        isPositive: true
    ),

    PriceHistory(
        date: "16 May 2026",
        price: "₹14600.00",
        change: "₹0",
        isPositive: true
    ),

    PriceHistory(
        date: "13 May 2026",
        price: "₹14600.00",
        change: "+₹100",
        isPositive: true
    ),

    PriceHistory(
        date: "4 May 2026",
        price: "₹14500.00",
        change: "-₹800",
        isPositive: false
    )
]
