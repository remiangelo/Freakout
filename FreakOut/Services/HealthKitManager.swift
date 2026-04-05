//
//  HealthKitManager.swift
//  FreakOut
//

import Foundation
import HealthKit

@Observable
final class HealthKitManager {
    static let shared = HealthKitManager()

    private let healthStore = HKHealthStore()
    var isAuthorized = false
    var latestHeartRate: Double?
    var todaySteps: Int = 0
    var lastNightSleep: Double?

    var isAvailable: Bool {
        HKHealthStore.isHealthDataAvailable()
    }

    func requestAuthorization() async -> Bool {
        guard isAvailable else { return false }

        let readTypes: Set<HKObjectType> = [
            HKObjectType.quantityType(forIdentifier: .heartRate)!,
            HKObjectType.quantityType(forIdentifier: .stepCount)!,
            HKObjectType.categoryType(forIdentifier: .sleepAnalysis)!
        ]

        do {
            try await healthStore.requestAuthorization(toShare: [], read: readTypes)
            isAuthorized = true
            return true
        } catch {
            return false
        }
    }

    func fetchTodaySteps() async -> Int {
        guard isAvailable else { return 0 }
        let stepsType = HKQuantityType(.stepCount)
        let startOfDay = Calendar.current.startOfDay(for: .now)
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: .now, options: .strictStartDate)

        do {
            let result = try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Double, Error>) in
                let query = HKStatisticsQuery(quantityType: stepsType, quantitySamplePredicate: predicate, options: .cumulativeSum) { _, statistics, error in
                    if let error {
                        continuation.resume(throwing: error)
                    } else {
                        let sum = statistics?.sumQuantity()?.doubleValue(for: .count()) ?? 0
                        continuation.resume(returning: sum)
                    }
                }
                healthStore.execute(query)
            }
            todaySteps = Int(result)
            return Int(result)
        } catch {
            return 0
        }
    }

    func fetchLatestHeartRate() async -> Double? {
        guard isAvailable else { return nil }
        let hrType = HKQuantityType(.heartRate)
        let sortDescriptor = NSSortDescriptor(key: HKSampleSortIdentifierEndDate, ascending: false)

        do {
            let result = try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Double?, Error>) in
                let query = HKSampleQuery(sampleType: hrType, predicate: nil, limit: 1, sortDescriptors: [sortDescriptor]) { _, samples, error in
                    if let error {
                        continuation.resume(throwing: error)
                    } else {
                        let sample = samples?.first as? HKQuantitySample
                        let bpm = sample?.quantity.doubleValue(for: HKUnit.count().unitDivided(by: .minute()))
                        continuation.resume(returning: bpm)
                    }
                }
                healthStore.execute(query)
            }
            latestHeartRate = result
            return result
        } catch {
            return nil
        }
    }

    func fetchLastNightSleep() async -> (duration: Double, bedtime: Date, wakeTime: Date)? {
        guard isAvailable else { return nil }
        let sleepType = HKCategoryType(.sleepAnalysis)
        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Calendar.current.startOfDay(for: .now))!
        let predicate = HKQuery.predicateForSamples(withStart: yesterday, end: .now, options: .strictStartDate)
        let sortDescriptor = NSSortDescriptor(key: HKSampleSortIdentifierEndDate, ascending: false)

        do {
            let result = try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<(Double, Date, Date)?, Error>) in
                let query = HKSampleQuery(sampleType: sleepType, predicate: predicate, limit: HKObjectQueryNoLimit, sortDescriptors: [sortDescriptor]) { _, samples, error in
                    if let error {
                        continuation.resume(throwing: error)
                    } else {
                        guard let samples = samples as? [HKCategorySample] else {
                            continuation.resume(returning: nil)
                            return
                        }
                        let asleepSamples = samples.filter {
                            $0.value == HKCategoryValueSleepAnalysis.asleepUnspecified.rawValue ||
                            $0.value == HKCategoryValueSleepAnalysis.asleepCore.rawValue ||
                            $0.value == HKCategoryValueSleepAnalysis.asleepDeep.rawValue ||
                            $0.value == HKCategoryValueSleepAnalysis.asleepREM.rawValue
                        }
                        guard !asleepSamples.isEmpty else {
                            continuation.resume(returning: nil)
                            return
                        }
                        let totalSeconds = asleepSamples.reduce(0.0) { $0 + $1.endDate.timeIntervalSince($1.startDate) }
                        let hours = totalSeconds / 3600.0
                        let earliest = asleepSamples.map(\.startDate).min() ?? .now
                        let latest = asleepSamples.map(\.endDate).max() ?? .now
                        continuation.resume(returning: (hours, earliest, latest))
                    }
                }
                healthStore.execute(query)
            }
            lastNightSleep = result?.0
            return result
        } catch {
            return nil
        }
    }

    func refreshAll() async {
        _ = await fetchTodaySteps()
        _ = await fetchLatestHeartRate()
        _ = await fetchLastNightSleep()
    }
}
