//
//  OrbRenderer.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import SwiftUI

func drawOrb(
    ctx: inout GraphicsContext,
    center: CGPoint,
    radius: CGFloat,
    visual: OrbVisualState
) {
    let glow = radius * (2.2 + visual.softness)

    // Glow
    ctx.addFilter(.blur(radius: glow * 0.25))
    ctx.fill(
        Path(ellipseIn: CGRect(
            x: center.x - glow,
            y: center.y - glow,
            width: glow * 2,
            height: glow * 2
        )),
        with: .radialGradient(
            Gradient(colors: [
                Color(
                    hue: visual.hue,
                    saturation: visual.saturation,
                    brightness: visual.brightness
                ).opacity(0.35),
                .clear
            ]),
            center: center,
            startRadius: 0,
            endRadius: glow
        )
    )

    ctx.drawLayer { _ in }

    // Core
    let orb = Path(ellipseIn: CGRect(
        x: center.x - radius,
        y: center.y - radius,
        width: radius * 2,
        height: radius * 2
    ))

    ctx.fill(
        orb,
        with: .radialGradient(
            Gradient(colors: [
                Color(
                    hue: visual.hue,
                    saturation: visual.saturation,
                    brightness: min(1, visual.brightness * 1.05)
                ),
                Color(
                    hue: visual.hue + 0.06,
                    saturation: visual.saturation * 0.9,
                    brightness: visual.brightness * 0.55
                )
            ]),
            center: CGPoint(
                x: center.x - radius * 0.25,
                y: center.y - radius * 0.3
            ),
            startRadius: 0,
            endRadius: radius
        )
    )
}
