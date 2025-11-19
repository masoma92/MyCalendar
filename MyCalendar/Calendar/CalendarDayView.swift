//
//  CalendarDayView.swift
//  MyCalendar
//
//  Created by Soma Makai on 2025. 11. 19..
//

import SwiftUI

struct CalendarDayViewModel {
    let day: Date
    let isCurrentMonth: Bool
    let isSelected: Bool
    let hasEvents: Bool
    let isAvailable: Bool
    var isVisible: Bool = true
}

struct CalendarDayView: View {

    public let vm: CalendarDayViewModel

    public let onSelected: (CalendarDayViewModel) -> Void

    let selectedTextColor: Color = .white
    let textColor: Color = .primary

    var body: some View {
        Button {
            if vm.isAvailable {
                onSelected(vm)
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(vm.isSelected ? Color.orange : .clear)
                VStack(alignment: .center, spacing: 0) {
                    Text(
                        Calendar.current.component(.day, from: vm.day)
                            .description
                    )
                    .strikethrough(!vm.isAvailable)
                    .foregroundStyle(
                        vm.isCurrentMonth && vm.isAvailable
                        ? (vm.isSelected ? selectedTextColor : textColor)
                        : .gray)
                    Circle()
                        .fill(
                            vm.hasEvents
                            ? (vm.isSelected
                               ? selectedTextColor :
                                (vm.isCurrentMonth && vm.isAvailable) ? textColor : .gray) : .clear
                        )
                        .frame(width: 3, height: 3)
                }
            }
            .opacity(vm.isVisible ? 1 : 0)
            .accessibilityHidden(!vm.isVisible)
        }
        .buttonStyle(BorderlessButtonStyle())
    }
}

#Preview("Default Day") {
    CalendarDayView(
        vm: CalendarDayViewModel(
            day: Date(),
            isCurrentMonth: true,
            isSelected: false,
            hasEvents: true,
            isAvailable: true
        ),
        onSelected: { _ in }
    )
    .frame(width: 50, height: 50)
    .padding()
}

#Preview("Selected Day") {
    CalendarDayView(
        vm: CalendarDayViewModel(
            day: Date(),
            isCurrentMonth: true,
            isSelected: true,
            hasEvents: true,
            isAvailable: true
        ),
        onSelected: { _ in }
    )
    .frame(width: 50, height: 50)
    .padding()
}

#Preview("Unavailable Day") {
    CalendarDayView(
        vm: CalendarDayViewModel(
            day: Date(),
            isCurrentMonth: true,
            isSelected: false,
            hasEvents: false,
            isAvailable: false
        ),
        onSelected: { _ in }
    )
    .frame(width: 50, height: 50)
    .padding()
}

#Preview("Other Month Day") {
    CalendarDayView(
        vm: CalendarDayViewModel(
            day: Date(),
            isCurrentMonth: false,
            isSelected: false,
            hasEvents: true,
            isAvailable: true
        ),
        onSelected: { _ in }
    )
    .frame(width: 50, height: 50)
    .padding()
}

#Preview("Multiple Days") {
    HStack(spacing: 4) {
        CalendarDayView(
            vm: CalendarDayViewModel(
                day: Date(),
                isCurrentMonth: true,
                isSelected: false,
                hasEvents: true,
                isAvailable: true
            ),
            onSelected: { _ in }
        )
        .frame(width: 50, height: 50)
        
        CalendarDayView(
            vm: CalendarDayViewModel(
                day: Date().addDays(1),
                isCurrentMonth: true,
                isSelected: true,
                hasEvents: false,
                isAvailable: true
            ),
            onSelected: { _ in }
        )
        .frame(width: 50, height: 50)
        
        CalendarDayView(
            vm: CalendarDayViewModel(
                day: Date().addDays(2),
                isCurrentMonth: true,
                isSelected: false,
                hasEvents: true,
                isAvailable: false
            ),
            onSelected: { _ in }
        )
        .frame(width: 50, height: 50)
    }
    .padding()
}
