//
//  LogEntryView.swift
//  FreakOut
//

import SwiftUI
import SwiftData

struct LogEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.retroTheme) private var theme
    @State private var viewModel = LogEntryViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Step indicator
                stepIndicator
                    .padding(.top, 8)

                // Content
                TabView(selection: $viewModel.currentStep) {
                    StressLogStep(viewModel: viewModel)
                        .tag(0)
                    MoodLogStep(viewModel: viewModel)
                        .tag(1)
                    SleepLogStep(viewModel: viewModel)
                        .tag(2)
                    ActivityLogStep(viewModel: viewModel)
                        .tag(3)
                    NotesLogStep(viewModel: viewModel)
                        .tag(4)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.spring(duration: 0.3), value: viewModel.currentStep)

                // Navigation buttons
                navigationBar
                    .padding()
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    PixelText(text: "LOG ENTRY", size: 12)
                }
            }
            .overlay {
                if viewModel.didSave {
                    saveConfirmation
                }
            }
        }
        .background(theme.backgroundColor.ignoresSafeArea())
    }

    private var stepIndicator: some View {
        HStack(spacing: 8) {
            ForEach(0..<viewModel.totalSteps, id: \.self) { step in
                Capsule()
                    .fill(step <= viewModel.currentStep ? theme.accentColor : RetroColors.pixelBorder.opacity(0.3))
                    .frame(height: 4)
                    .animation(.spring(duration: 0.3), value: viewModel.currentStep)
            }
        }
        .padding(.horizontal, 24)
    }

    private var navigationBar: some View {
        HStack {
            if viewModel.canGoBack {
                PixelButton(title: "BACK", icon: "chevron.left", color: RetroColors.nesDarkGray, isSmall: true) {
                    viewModel.back()
                }
            }

            Spacer()

            if viewModel.currentStep == viewModel.totalSteps - 1 {
                PixelButton(title: "SAVE", icon: "checkmark", color: RetroColors.nesGreen) {
                    viewModel.save(context: modelContext)
                }
            } else {
                PixelButton(title: "NEXT", icon: "chevron.right") {
                    viewModel.next()
                }
            }
        }
    }

    private var saveConfirmation: some View {
        VStack(spacing: 16) {
            PixelIcon(type: .star, size: 48, color: RetroColors.nesGreen)
            PixelText(text: "SAVED!", size: 16)
            PixelButton(title: "NEW ENTRY", icon: "plus", isSmall: true) {
                viewModel.reset()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.ultraThinMaterial)
        .transition(.opacity)
    }
}

#Preview {
    LogEntryView()
        .modelContainer(for: DailyLog.self, inMemory: true)
}
