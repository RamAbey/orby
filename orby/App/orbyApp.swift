//
//  orbyApp.swift
//  orby
//
//  Created by Ramanan Abeyakaran on 12/19/25.
//

import SwiftUI

@main
struct orbyApp: App {
    @StateObject private var store = UsageStore()
    
    var body: some Scene {
        WindowGroup {
            RootView().environmentObject(store)
        }
    }
}
