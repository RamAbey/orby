//
//  RootView.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var store: UsageStore
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if let stats = store.stats {
                OrbScreen(stats: stats)
            } else {
                ProgressView().tint(.white)
            }
        }
        .onAppear {
            store.initializeIfNeeded()
        }
    }
}
