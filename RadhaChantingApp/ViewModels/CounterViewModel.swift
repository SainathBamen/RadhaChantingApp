//
//  CounterViewModel.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 20/09/25.
//



import SwiftUI
import SwiftData

@Model
class DailyCounterModel{
    var value: Int
    var date: Date
    
    init(value: Int = 0, date: Date = Date()){
        self.value = value
        self.date = date
    }
}


@MainActor
class CounterViewModel: ObservableObject {
    @Published var todayCount: Int = 0
    @Published var counters: [DailyCounterModel] = []
    
    private var context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
        fetchCounters()
    }
    
    func fetchCounters() {
        let descriptor = FetchDescriptor<DailyCounterModel>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        
        do {
            counters = try context.fetch(descriptor)
            updateTodayCount()
        } catch {
            print("Error fetching counters: \(error)")
        }
    }

    func updateTodayCount() {
        let today = Calendar.current.startOfDay(for: Date())
        todayCount = counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) })?.value ?? 0
    }
    
    func incrementCounter() {
        let today = Calendar.current.startOfDay(for: Date())
        
        if let todayCounter = counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) }) {
            todayCounter.value += 1
        } else {
            let newCounter = DailyCounterModel(value: 1, date: Date())
            context.insert(newCounter)
        }
        
        do {
            try context.save()
            fetchCounters() // Refresh counters & todayCount
        } catch {
            print("❌ Save failed: \(error.localizedDescription)")
        }
        
        // Haptic Feedback
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.impactOccurred()
    }
}
