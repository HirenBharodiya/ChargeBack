//
//  CreateSubscriptionViewModel.swift
//  ChargeBack
//
//  Created by Hiren Bharodiya on 06/11/25.
//

import Foundation

final class CreateSubscriptionViewModel {
    
    var subscription = SubscriptionModel(serviceName: "Netflix", amount: 15, category: "Subscription", startDate: "Dec 15, 2025", frequency: "Weekly", isActive: true)

    var services = ["Netflix", "Hulu", "Spotify", "PlayStation+", "Paramount+", "YouTube Music"]
    var categories = ["Subscription", "Utility", "Card Payment", "Loan", "Rent"]
    var frequencies = ["Weekly", "Monthly", "Annually"]
    
    let subscriptions: [SubscriptionModel] = [
        SubscriptionModel(serviceName: "Netflix", amount: 15, category: "Subscription", startDate: "Dec 15, 2025", frequency: "Weekly", isActive: true),
        SubscriptionModel(serviceName: "Hulu", amount: 12, category: "Subscription", startDate: "Nov 10, 2025", frequency: "Monthly", isActive: true),
        SubscriptionModel(serviceName: "Spotify", amount: 10, category: "Card Payment", startDate: "Oct 1, 2025", frequency: "Monthly", isActive: false),
        SubscriptionModel(serviceName: "PlayStation+", amount: 25, category: "Utility", startDate: "Jan 5, 2026", frequency: "Annually", isActive: true),
        SubscriptionModel(serviceName: "Paramount+", amount: 9, category: "Loan", startDate: "Sep 12, 2025", frequency: "Monthly", isActive: true),
        SubscriptionModel(serviceName: "YouTube Music", amount: 13, category: "Rent", startDate: "Aug 20, 2025", frequency: "Monthly", isActive: false)
    ]

    func updateService(_ name: String) {
        subscription.serviceName = name
    }

    func updateAmount(_ amount: Double) {
        subscription.amount = amount
    }

    func updateCategory(_ name: String) {
        subscription.category = name
    }

    func updateDate(_ date: String) {
        subscription.startDate = date
    }

    func updateFrequency(_ freq: String) {
        subscription.frequency = freq
    }

    func toggleActive(_ active: Bool) {
        subscription.isActive = active
    }
}

