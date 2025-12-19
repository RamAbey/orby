//
//  OrbUpdater.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import Foundation

struct OrbMath {
    private let good: Double = 20 * 60
    private let bad: Double = 3 * 60 * 60
    
    func state(avgSeconds: Double) -> OrbVisualState {
        let u = clamp((avgSeconds - good) / (bad - good), 0, 1)
        let severity = pow(u, 1.6)
        let vitality = 1 - severity
        
        return OrbVisualState(
            vitality: vitality,
            brightness: lerp(0.25, 1.0, vitality),
            saturation: lerp(0.25, 0.95, vitality),
            softness: lerp(0.2, 0.6, vitality),
            pulseAmplitude: lerp(0.004, 0.02, vitality),
            pulseHz: lerp(0.06, 0.16, vitality),
            hue: lerp(0.62, 0.08, vitality)
        )
    }
    
    private func lerp(_ a: Double, _ b: Double, _ t: Double) -> Double {
        a + (b - a) * t
    }
    
    private func clamp(_ x: Double, _ a: Double, _ b: Double) -> Double {
        min(max(x, a), b)
    }
}
