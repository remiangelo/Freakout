//
//  SettingsView.swift
//  FreakOut
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.retroTheme) private var theme
    @State private var viewModel = SettingsViewModel()
    @State private var showDeleteConfirmation = false

    var body: some View {
        NavigationStack {
            List {
                // HealthKit
                Section {
                    HStack {
                        Label("Apple Health", systemImage: "heart.fill")
                        Spacer()
                        if viewModel.healthKitEnabled {
                            PixelText(text: "ON", size: 8, color: RetroColors.nesGreen)
                        } else {
                            Button("Enable") {
                                Task { await viewModel.requestHealthKit() }
                            }
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(theme.accentColor)
                        }
                    }
                } header: {
                    PixelText(text: "HEALTH", size: 8, color: theme.textSecondary)
                }

                // Notifications
                Section {
                    if !viewModel.notificationsEnabled {
                        Button("Enable Notifications") {
                            Task { await viewModel.requestNotifications() }
                        }
                        .font(RetroFonts.captionMono)
                    } else {
                        Toggle("Morning Reminder", isOn: $viewModel.morningReminder)
                            .font(RetroFonts.captionMono)
                            .onChange(of: viewModel.morningReminder) { _, _ in viewModel.updateReminders() }

                        if viewModel.morningReminder {
                            DatePicker("Time", selection: $viewModel.morningTime, displayedComponents: .hourAndMinute)
                                .font(RetroFonts.captionMono)
                                .onChange(of: viewModel.morningTime) { _, _ in viewModel.updateReminders() }
                        }

                        Toggle("Evening Reminder", isOn: $viewModel.eveningReminder)
                            .font(RetroFonts.captionMono)
                            .onChange(of: viewModel.eveningReminder) { _, _ in viewModel.updateReminders() }

                        if viewModel.eveningReminder {
                            DatePicker("Time", selection: $viewModel.eveningTime, displayedComponents: .hourAndMinute)
                                .font(RetroFonts.captionMono)
                                .onChange(of: viewModel.eveningTime) { _, _ in viewModel.updateReminders() }
                        }
                    }
                } header: {
                    PixelText(text: "REMINDERS", size: 8, color: theme.textSecondary)
                }

                // About
                Section {
                    HStack {
                        Text("Version")
                            .font(RetroFonts.captionMono)
                        Spacer()
                        Text("1.0.0")
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(theme.textSecondary)
                    }
                    HStack {
                        Text("Pixel Art")
                            .font(RetroFonts.captionMono)
                        Spacer()
                        Text("pxlkit.xyz")
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(theme.textSecondary)
                    }
                } header: {
                    PixelText(text: "ABOUT", size: 8, color: theme.textSecondary)
                }

                // Data
                Section {
                    Button(role: .destructive) {
                        showDeleteConfirmation = true
                    } label: {
                        Label("Delete All Data", systemImage: "trash.fill")
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(RetroColors.nesRed)
                    }
                } header: {
                    PixelText(text: "DATA", size: 8, color: theme.textSecondary)
                }
            }
            .scrollContentBackground(.hidden)
            .tint(theme.accentColor)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    PixelText(text: "SETTINGS", size: 12)
                }
            }
            .alert("Delete All Data?", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete", role: .destructive) {
                    viewModel.deleteAllData(context: modelContext)
                }
            } message: {
                Text("This will permanently delete all your logged entries. This action cannot be undone.")
            }
            .onAppear {
                viewModel.load()
            }
        }
        .background(theme.backgroundColor.ignoresSafeArea())
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: DailyLog.self, inMemory: true)
}
