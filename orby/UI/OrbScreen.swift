//
//  OrbScreen.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import SwiftUI

struct OrbScreen: View {
    let stats: UsageStats
    private let math = OrbMath()

    var body: some View {
        let visual = math.state(avgSeconds: stats.dailyAverageSeconds)

        VStack {
            Spacer()

            OrbView(visual: visual)
                .frame(width: 320, height: 420)

            Spacer()

            Text(copy(for: visual.vitality))
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(.white.opacity(0.75))
                .padding(.bottom, 24)
        }
    }

    private func copy(for vitality: Double) -> String {
        switch vitality {
        case 0.75...: return "Your balance is strong."
        case 0.45..<0.75: return "Holding steady."
        default: return "A little dim today."
        }
    }
}
