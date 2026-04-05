//
//  FreakOutApp.swift
//  FreakOut
//
//  Created by Rémi Beltram on 2026/04/05.
//

import SwiftUI
import SwiftData

@main
struct FreakOutApp: App {
    @State private var theme = RetroTheme()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            DailyLog.self,
            StressEntry.self,
            MoodEntry.self,
            SleepEntry.self,
            ActivityEntry.self
        ])

        let appGroupURL = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: "group.FreakOut.FreakOut")

        var config: ModelConfiguration
        if let appGroupURL {
            let storeURL = appGroupURL.appendingPathComponent("FreakOut.store")
            config = ModelConfiguration("FreakOut", schema: schema, url: storeURL)
        } else {
            config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        }

        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    init() {
        RetroFonts.registerFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.retroTheme, theme)
        }
        .modelContainer(sharedModelContainer)
    }
}
