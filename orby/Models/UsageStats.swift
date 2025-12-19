//
//  UsageStats.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import Foundation

struct UsageStats: Codable {
    let installDate: Date
    var dailyAverageSeconds: Double
}
