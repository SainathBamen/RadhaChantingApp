//
//  RadhaChantingAppApp.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 18/09/25.
//




// MARK: - Main App
import SwiftUI
import SwiftData


@available(iOS 26.0, *)
@main
struct RadhaChantingApp: App {
    var body: some Scene {
        WindowGroup {
//            CounterView2()
            CounterView2()
        }
        .modelContainer(for: [DailyCounter.self]) // ✅ Real persistent storage
    }
}
