//
//  StreakView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftUI
import SwiftData
struct StreakView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var router: NavigationRouter
    @State private var userActivityService: UserActivityService? = nil
    @Query private var profiles: [UserProfile]
    var columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        VStack{
            Spacer()
            VStack(spacing: 32){
                VStack(spacing: 4){
                    ZStack {
                        if (userActivityService?.calculateStreak() ?? 0) == 0 {
                            Image("flame-gray")
                                .resizable()
                                .frame(maxWidth: 105, maxHeight: 140)
                        } else if let streak = userActivityService?.calculateStreak() {
                            Image("fire")
                                .resizable()
                                .frame(maxWidth: 105, maxHeight: 140)
                            Text("\(streak)")
                                .foregroundColor(.white)
                                .font(.system(size: 100, weight: .semibold))
                        }
                    }

                    Text("Day Streak this week!")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Color.black)
                }
                VStack(spacing: 16) {
                    let calendar = Calendar.current
                    let today = calendar.startOfDay(for: Date())
                    let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today))!
                    let days = (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: startOfWeek) }
                    let activitiesThisWeek = userActivityService?.activitiesThisWeek() ?? []

                    LazyVGrid(columns: columns) {
                        ForEach(days, id: \.self) { day in
                            let dayName = calendar.shortWeekdaySymbols[calendar.component(.weekday, from: day) - 1]
                            let isActive = activitiesThisWeek.contains { $0 == day }
                            let isPast = day < today

                            VStack {
                                Text(dayName.prefix(3)) // Sun, Mon, Tue...
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundColor(isActive ? Color(red: 0.98, green: 0.5, blue: 0.14) : Color.grey300)

                                if isActive {
                                    Image("fire")
                                        .resizable()
                                        .frame(width: 31, height: 38)
                                } else if isPast {
                                    ZStack{
                                        Circle()
                                            .frame(width: 35, height: 35)
                                            .foregroundColor(.white)
                                        Image("not-streak")
                                            .resizable()
                                            .frame(width: 30, height: 30)
                                    }
                                    
                                } else {
                                    Circle()
                                        .frame(width: 35, height: 35)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
                }.padding()

                Spacer()
                Button{
                    router.navigateBack()
                } label: {
                    Text("Close")
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.white)
                        .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 18)
                .background(Color.primary500)
                .frame(maxWidth: .infinity)
                .cornerRadius(16)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.secondary500)
        .navigationTitle("Streak")
        .onAppear{
            if userActivityService == nil {
                userActivityService = UserActivityService(modelContext: modelContext)
            }
        }
    }
}

#Preview {
    StreakView()
}
