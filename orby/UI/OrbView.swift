//
//  OrbView.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import SwiftUI

struct OrbView: View {
    let visual: OrbVisualState
    @State private var start = Date()

    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSince(start)
            let pulse = 1 + visual.pulseAmplitude * sin(2 * .pi * visual.pulseHz * t)

            Canvas { ctx, size in
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                let r = min(size.width, size.height) * 0.26 * pulse

                drawOrb(
                    ctx: &ctx,
                    center: center,
                    radius: r,
                    visual: visual
                )
            }
            .drawingGroup()
        }
        .onAppear { start = Date() }
    }
}
