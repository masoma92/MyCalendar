//
//  CalendarMonthView.swift
//  MyCalendar
//
//  Created by Soma Makai on 2025. 11. 19..
//

import SwiftUI

struct CalendarMonthView : View {
    @Binding var selectedDate: Date
    
    public var onSelected: (CalendarDayViewModel) -> Void = { _ in }
    
    let currentPagedMonth: Date
    
    var body: some View {
        let calendarEntries = constructCalendar(selectedDate)
        
        VStack(spacing: 0) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 1), count: 7), spacing: 1) {
                ForEach(calendarEntries.indices, id: \.self) { index in
                    CalendarDayView(
                        vm: calendarEntries[index],
                        onSelected: {
                            selectedDate = $0.day
                            onSelected($0)
                        }
                    )
                    .frame(height: 30)
                    .padding(5)
                }
            }
        }
        .onAppear {
            if !currentPagedMonth.sameMonthAs(selectedDate) { return }
        }
        .onChange(of: selectedDate) {
            if !currentPagedMonth.sameMonthAs(selectedDate) { return }
        }
    }
    
    func getDayIndex(_ date: Date) -> Int {
        Calendar.current.dateComponents([.weekday], from: date).weekday ?? 0
    }
    
    func constructCalendar(_ date: Date) -> [CalendarDayViewModel] {
        let firstDay = date.startOfMonth()
        let firstDayIndex = getDayIndex(firstDay) - 1
        
        let lastDay = date.endOfMonth()
        let lastDayIndex = getDayIndex(lastDay)
        
        var result: [CalendarDayViewModel] = []
        
        let currentMonth = Calendar.current.dateComponents([.month], from: date).month
        
        if let firstGridDay = Calendar.current.date(byAdding: Calendar.Component.day, value: -firstDayIndex, to: firstDay) {
            if let lastGridDay = Calendar.current.date(byAdding: Calendar.Component.day, value: 7 - lastDayIndex, to: lastDay) {
                var day = firstGridDay
                while day <= lastGridDay {
                    result.append(.init(
                        day: day,
                        isCurrentMonth: Calendar.current.dateComponents([.month], from: day).month == currentMonth,
                        isSelected: day.sameDayAs(date),
                        hasEvents: false,
                        isAvailable: true,
                        isVisible: day.sameMonthAs(date)))
                    day = Calendar.current.date(byAdding: Calendar.Component.day, value: 1, to: day) ?? day
                }
            }
        }
        
        return result
    }
}

#Preview("Current Month") {
    struct PreviewWrapper: View {
        @State private var selectedDate = Date()
        
        var body: some View {
            VStack {
                Text(selectedDate.getMonthName())
                    .font(.headline)
                    .padding()
                
                CalendarMonthView(
                    selectedDate: $selectedDate,
                    currentPagedMonth: Date()
                )
                .padding()
            }
        }
    }
    
    return PreviewWrapper()
}

#Preview("With Custom Date") {
    struct PreviewWrapper: View {
        @State private var selectedDate = Date().addDays(15)
        
        var body: some View {
            VStack {
                Text(selectedDate.getMonthName())
                    .font(.headline)
                    .padding()
                
                Text("Selected: \(selectedDate.getDay())")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                CalendarMonthView(
                    selectedDate: $selectedDate,
                    currentPagedMonth: Date()
                )
                .padding()
            }
        }
    }
    
    return PreviewWrapper()
}

#Preview("Multiple Months") {
    struct PreviewWrapper: View {
        @State private var selectedDate1 = Date()
        @State private var selectedDate2 = Date().addMonths(1)
        
        var body: some View {
            VStack(spacing: 20) {
                VStack {
                    Text(selectedDate1.getMonthName())
                        .font(.headline)
                    
                    CalendarMonthView(
                        selectedDate: $selectedDate1,
                        currentPagedMonth: Date()
                    )
                }
                
                Divider()
                
                VStack {
                    Text(selectedDate2.getMonthName())
                        .font(.headline)
                    
                    CalendarMonthView(
                        selectedDate: $selectedDate2,
                        currentPagedMonth: Date().addMonths(1)
                    )
                }
            }
            .padding()
        }
    }
    
    return PreviewWrapper()
}
