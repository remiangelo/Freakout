//
//  ContentView.swift
//  FreakOut
//
//  Created by Rémi Beltram on 2026/04/05.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedTab = 0
    @Environment(\.retroTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            ParticleOverlayView(activeTab: selectedTab)
                .ignoresSafeArea()

            TabView(selection: $selectedTab) {
                Tab("Home", systemImage: "house.fill", value: 0) {
                    GlassEffectContainer {
                        DashboardView()
                    }
                }

                Tab("Log", systemImage: "plus.circle.fill", value: 1) {
                    GlassEffectContainer {
                        LogEntryView()
                    }
                }

                Tab("History", systemImage: "chart.bar.fill", value: 2) {
                    GlassEffectContainer {
                        HistoryView()
                    }
                }

                Tab("Settings", systemImage: "gearshape.fill", value: 3) {
                    GlassEffectContainer {
                        SettingsView()
                    }
                }
            }
            .tint(theme.accentColor)
        }
        .onChange(of: colorScheme) { _, newValue in
            theme.isDarkMode = newValue == .dark
        }
        .onAppear {
            theme.isDarkMode = colorScheme == .dark
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [
            DailyLog.self,
            StressEntry.self,
            MoodEntry.self,
            SleepEntry.self,
            ActivityEntry.self
        ], inMemory: true)
}
