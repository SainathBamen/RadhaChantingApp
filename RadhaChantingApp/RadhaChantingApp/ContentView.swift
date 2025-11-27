//
//  ContentView.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 18/09/25.
//

import SwiftUI
import SwiftData

//// MARK: - Model
//@Model
//class DailyCounter {
//    var value: Int
//    var date: Date
//    
//    init(value: Int = 0, date: Date = Date()) {
//        self.value = value
//        self.date = date
//    }
//}
//
//
//
//// MARK: - Counter Screen
//struct CounterView2: View {
//    
//    
//    @Environment(\.modelContext) private var context
//    
//    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
//    
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                
//                Color.white.ignoresSafeArea()
//                
//                VStack(spacing: 20) {
//                    Text("Today’s Count: \(todayCount)")
//                        .font(.largeTitle)
//                        .bold()
//                    
//                    Text("Tap anywhere 👆")
//                        .font(.title2)
//                        .foregroundColor(.gray)
//                    
//                    NavigationLink("Show History ➡️") {
//                        HistoryView2()
//                    }
//                    .padding(.top, 30)
//                }
//            }
//            .onTapGesture {
//                incrementCounter()
//            }
//        }
//    }
//    
//    // MARK: - Helper
//    private var todayCount: Int {
//        let today = Calendar.current.startOfDay(for: Date())
//        return counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) })?.value ?? 0
//    }
//    
//    private func incrementCounter() {
//        let today = Calendar.current.startOfDay(for: Date())
//        
//        if let todayCounter = counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) }) {
//            todayCounter.value += 1
//            print("🔄 Updated today’s record → \(todayCounter.value)")
//        } else {
//            let newCounter = DailyCounter(value: 1, date: Date())
//            context.insert(newCounter)
//            print("✨ New record added → \(newCounter.value) on \(newCounter.date)")
//        }
//        
//        do {
//            try context.save()
//            print("✅ Saved successfully")
//        } catch {
//            print("❌ Save failed: \(error.localizedDescription)")
//        }
//        
//        // Haptic Feedback
//        let generator = UIImpactFeedbackGenerator(style: .heavy)
//        generator.impactOccurred()
//    }
//}
//
//// MARK: - History Screen
//struct HistoryView2: View {
//    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
//    
//    var body: some View {
//        List(counters) { counter in
//            HStack {
//                Text("TotalCount: \(counter.value)")
//                    .bold()
//                Spacer()
//                Text(counter.date.formatted(date: .abbreviated, time: .omitted))
//                    .foregroundColor(.gray)
//            }
//        }
//        .navigationTitle("Daily History")
//    }
//}
//
//// MARK: - Preview
//#Preview {
//    CounterView2()
//        .modelContainer(for: DailyCounter.self, inMemory: true) // Preview ke liye fine
//}




//import SwiftUI
//import SwiftData
//
//// MARK: - Model
//@Model
//class DailyCounter {
//    var value: Int
//    var date: Date
//    
//    init(value: Int = 0, date: Date = Date()) {
//        self.value = value
//        self.date = date
//    }
//}
//
//// MARK: - Counter Screen
//struct CounterView2: View {
//    
//    @Environment(\.modelContext) private var context
//    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
//    
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                
//                // 🔥 YOUR ROTATING ANIMATION HERE 🔥
//                RotatingCircleTextView()
////                    .opacity(0.25) // थोड़ा fade so content clearly दिखे
//                
//                VStack(spacing: 20) {
//                    Text("Today’s Count: \(todayCount)")
//                        .font(.largeTitle)
//                        .bold()
//                    
//                    Text("Tap anywhere 👆")
//                        .font(.title2)
//                        .foregroundColor(.gray)
//                    
//                    NavigationLink("Show History ➡️") {
//                        HistoryView2()
//                    }
//                    .padding(.top, 30)
//                }
//            }
//            .onTapGesture {
//                incrementCounter()
//            }
//        }
//    }
//    
//    // MARK: - Helper
//    private var todayCount: Int {
//        let today = Calendar.current.startOfDay(for: Date())
//        return counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) })?.value ?? 0
//    }
//    
//    private func incrementCounter() {
//        let today = Calendar.current.startOfDay(for: Date())
//        
//        if let todayCounter = counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) }) {
//            todayCounter.value += 1
//        } else {
//            let newCounter = DailyCounter(value: 1, date: Date())
//            context.insert(newCounter)
//        }
//        
//        try? context.save()
//        
//        UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
//    }
//}
//
//// MARK: - History Screen
//struct HistoryView2: View {
//    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
//    
//    var body: some View {
//        List(counters) { counter in
//            HStack {
//                Text("Total: \(counter.value)")
//                    .bold()
//                Spacer()
//                Text(counter.date.formatted(date: .abbreviated, time: .omitted))
//                    .foregroundColor(.gray)
//            }
//        }
//        .navigationTitle("Daily History")
//    }
//}
//
//// MARK: - PREVIEW
//#Preview {
//    CounterView2()
//        .modelContainer(for: DailyCounter.self, inMemory: true)
//}
//

import SwiftUI
import SwiftData

@Model
class DailyCounter {
    var value: Int
    var date: Date
    
    init(value: Int = 0, date: Date = Date()) {
        self.value = value
        self.date = date
    }
}

@available(iOS 26.0, *)
struct CounterView2: View {
    
    @Environment(\.modelContext) private var context
    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                Color.pink.opacity(0.3).ignoresSafeArea()
                
                // 🔥 FIXED ROTATING CIRCLE 🔥
                RotatingCircleTextView()
                    .frame(width: 430, height: 390)
                    .opacity(1)
                    .allowsHitTesting(true)
                
                VStack(spacing: 18) {
                    
                    Text("Today's Count: \(todayCount)")
                        .font(.custom( "", size: 32))
                        .bold()
                        .foregroundColor(.purple)
                    
                    Text("Tap anywhere 👆")
                        .font(.title3)
                        .foregroundColor(.gray)
                    
                    NavigationLink("Show History ➡️") {
                        HistoryView2()
                    }
                    .buttonStyle(.glass)
                    .padding(.top, 15)
                }
            }
            .onTapGesture {
                incrementCounter()
            }
        }
    }
    
    private var todayCount: Int {
        let today = Calendar.current.startOfDay(for: Date())
        return counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) })?.value ?? 0
    }
    
    private func incrementCounter() {
        let today = Calendar.current.startOfDay(for: Date())
        
        if let todayCounter = counters.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) }) {
            todayCounter.value += 1
        } else {
            let newCounter = DailyCounter(value: 1, date: Date())
            context.insert(newCounter)
        }
        try? context.save()
        UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
    }
}

struct HistoryView2: View {
    @Query(sort: \DailyCounter.date, order: .reverse) private var counters: [DailyCounter]
    
    var body: some View {
        List(counters) { counter in
            HStack {
                Text("Total: \(counter.value)")
                    .bold()
                Spacer()
                Text(counter.date.formatted(date: .abbreviated, time: .omitted))
                    .foregroundColor(.gray)
            }
        }
        .navigationTitle("Daily History")
    }
}

#Preview {
    if #available(iOS 26.0, *) {
        CounterView2()
            .modelContainer(for: DailyCounter.self, inMemory: true)
    } else {

    }
}
