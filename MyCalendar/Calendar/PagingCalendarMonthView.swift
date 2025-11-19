//
//  PagingCalendarMonthView.swift
//  MyCalendar
//
//  Created by Soma Makai on 2025. 11. 19..
//

import SwiftUI

struct PagingCalendarMonthView: View {
    @Binding var selectedDate: Date
    @State private var scrollPosition: Int? = nil
    @State private var months: [Date] = []
    @State private var currentMonthViewHeight: CGFloat = 240
    
    var body: some View {
        VStack(spacing: 0) {
            Text(selectedDate.getMonthAndYear())
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.vertical, 12)
            
            Divider()
            
            // Week day headers
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 1), count: 7), spacing: 1) {
                weekDayHeaderView("Sun")
                weekDayHeaderView("Mon")
                weekDayHeaderView("Tue")
                weekDayHeaderView("Wed")
                weekDayHeaderView("Thu")
                weekDayHeaderView("Fri")
                weekDayHeaderView("Sat")
            }.padding(.vertical, 10)
            
            Divider()
            
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(Array(months.enumerated()), id: \.offset) { index, month in
                        CalendarMonthView(
                            selectedDate: $selectedDate,
                            currentPagedMonth: month
                        )
                        .frame(width: UIScreen.main.bounds.width)
                        .readHeight { height in
                            if month.sameMonthAs(selectedDate) {
                                currentMonthViewHeight = height
                            }
                        }
                    }
                }
                .scrollTargetLayout()
            }
            .frame(height: currentMonthViewHeight)
            .scrollTargetBehavior(.viewAligned)
            .scrollBounceBehavior(.basedOnSize)
            .scrollPosition(id: $scrollPosition)
            .scrollIndicators(.never)
            .onAppear {
                months = generateMonths(centeredOn: selectedDate)
                scrollPosition = 10
            }
            .onChange(of: selectedDate) {
                if let index = months.firstIndex(where: { $0.sameMonthAs(selectedDate) }) {
                    scrollPosition = index
                } else {
                    months = generateMonths(centeredOn: selectedDate)
                    scrollPosition = 10
                }
            }
            .onChange(of: scrollPosition) {
                guard let index = scrollPosition else { return }
                
                if index == 0 {
                    let first = months.first ?? selectedDate
                    let newMonths = (1...10).map { first.addMonths(-$0) }.reversed()
                    months.insert(contentsOf: newMonths, at: 0)
                    
                    scrollPosition = index + newMonths.count
                    return
                }
                
                if index == months.count - 1 {
                    let last = months.last ?? selectedDate
                    let newMonths = (1...10).map { last.addMonths($0) }
                    months.append(contentsOf: newMonths)
                    return
                }
                
                let selectedMonth = months[index]
                if !selectedMonth.sameMonthAs(selectedDate) {
                    selectedDate = selectedMonth.startOfMonth()
                }
            }
            Divider()
        }
    }
    
    func weekDayHeaderView(_ name: String) -> some View {
        Text(name)
            .font(.subheadline)
            .foregroundStyle(Color.primary)
            .bold()
    }
    
    func generateMonths(centeredOn date: Date) -> [Date] {
        (0..<20).map { index in
            date.addMonths(index - 10)
        }
    }
}

#Preview {
    @Previewable @State var selectedDate: Date = {
        let calendar = Calendar.current
        let components = DateComponents(year: 2025, month: 8, day: 17)
        return calendar.date(from: components) ?? Date()
    }()
    
    PagingCalendarMonthView(
        selectedDate: $selectedDate
    )
}
