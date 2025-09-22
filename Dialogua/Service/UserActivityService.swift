//
//  UserActivityService.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import SwiftData
class UserActivityService {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func saveActivity(modelContext: ModelContext) {
        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: Date())
        let tomorrowStart = calendar.date(byAdding: .day, value: 1, to: todayStart)!
        
        let descriptor = FetchDescriptor<UserActivity>(
            predicate: #Predicate { activity in
                activity.date >= todayStart && activity.date < tomorrowStart
            }
        )
        
        let activities = try? modelContext.fetch(descriptor)
        
        if activities?.isEmpty == true {
            let activity = UserActivity(date: todayStart)
            modelContext.insert(activity)
            try? modelContext.save()
            print("📌 Aktivitas hari ini disimpan")
        } else {
            print("✅ Aktivitas hari ini sudah ada")
        }
    }

    func calculateStreak() -> Int {
        let descriptor = FetchDescriptor<UserActivity>(sortBy: [SortDescriptor(\.date)])
        guard let activities = try? modelContext.fetch(descriptor), !activities.isEmpty else {
            return 0
        }
        
        let calendar = Calendar.current
        var streak = 1
        for i in (1..<activities.count).reversed() {
            let prevDate = calendar.startOfDay(for: activities[i-1].date)
            let currDate = calendar.startOfDay(for: activities[i].date)
            let diff = calendar.dateComponents([.day], from: prevDate, to: currDate).day ?? 0
            if diff == 1 {
                streak += 1
            } else if diff > 1 {
                break
            }
        }
        
        let today = calendar.startOfDay(for: Date())
        let lastDate = calendar.startOfDay(for: activities.last!.date)
        let diffToToday = calendar.dateComponents([.day], from: lastDate, to: today).day ?? 0
        if diffToToday > 1 {
            return 0
        }
        
        return streak
    }
    
    func activitiesThisWeek() -> [Date] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today))!
        let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek)!

        let descriptor = FetchDescriptor<UserActivity>(
            predicate: #Predicate { $0.date >= startOfWeek && $0.date < endOfWeek },
            sortBy: [SortDescriptor(\.date)]
        )
        let activities = (try? modelContext.fetch(descriptor)) ?? []
        return activities.map { calendar.startOfDay(for: $0.date) }
    }

}
