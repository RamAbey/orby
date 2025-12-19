//
//  UsageStore.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import Foundation
import SwiftUI

@MainActor
final class UsageStore: ObservableObject {
    @Published private(set) var stats: UsageStats?
    
    private let key = "orby.stats"
    
    func initializeIfNeeded() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode(UsageStats.self, from: data) {
            stats = decoded
            return
        }
        let today = Calendar.current.startOfDay(for: Date())
        let initial = UsageStats(
            installDate: today,
            dailyAverageSeconds: 90 * 60
        )
        
        stats = initial
        save(initial)
    }
    
    func updateAverage(_ seconds: Double) {
        stats?.dailyAverageSeconds = seconds
        if let stats { save(stats) }
    }
    
    private func save(_ stats: UsageStats) {
        let data = try? JSONEncoder().encode(stats)
        UserDefaults.standard.set(data, forKey: key)
    }
}
