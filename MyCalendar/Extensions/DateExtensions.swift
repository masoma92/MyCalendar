//
//  DateExtensions.swift
//  MyCalendar
//
//  Created by Soma Makai on 2025. 11. 19..
//


import Foundation

extension Date {
    
    func startOfDay() -> Date {
        return Calendar.current.startOfDay(for: self)
    }
    
    func endOfDay() -> Date {
        return Calendar.current.date(byAdding: .day, value: 1, to: self.startOfDay())!.addSeconds(-1)
    }

    func startOfMonth() -> Date {
        Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: self))!
    }
    
    func endOfMonth() -> Date {
        let calendar = Calendar.current
        let startOfNextMonth = calendar.date(byAdding: DateComponents(month: 1), to: startOfMonth())!
        return calendar.date(byAdding: DateComponents(second: -1), to: startOfNextMonth)!
    }

    func addSeconds(_ second: Int) -> Date {
        return Calendar.current.date(byAdding: .second, value: second, to: self)!
    }
    
    func addMinutes(_ minute: Int) -> Date {
        return Calendar.current.date(byAdding: .minute, value: minute, to: self)!
    }

    func addHours(_ hour: Int) -> Date {
        return Calendar.current.date(byAdding: .hour, value: hour, to: self)!
    }

    func addDays(_ days: Int) -> Date {
        return Calendar.current.date(byAdding: .day, value: days, to: self)!
    }

    func addMonths(_ months: Int) -> Date {
        return Calendar.current.date(byAdding: .month, value: months, to: self)!
    }
    
    func addYears(_ years: Int) -> Date {
        return Calendar.current.date(byAdding: .year, value: years, to: self)!
    }

    func setSecond(_ second: Int) -> Date {
        return Calendar.current.date(bySetting: .second, value: second, of: self)!
    }
    
    func setMinute(_ minute: Int) -> Date {
        return Calendar.current.date(bySetting: .minute, value: minute, of: self)!
    }

    func setHour(_ hour: Int) -> Date {
        return Calendar.current.date(bySetting: .hour, value: hour, of: self)!
    }
    
    func setDay(_ day: Int) -> Date {
        return Calendar.current.date(bySetting: .day, value: day, of: self)!
    }

    func setMonth(_ month: Int) -> Date {
        return Calendar.current.date(bySetting: .month, value: month, of: self)!
    }

    func setYear(_ year: Int) -> Date {
        return Calendar.current.date(bySetting: .year, value: year, of: self)!
    }

    func getSecond() -> Int {
        return Calendar.current.component(.second, from: self)
    }

    func getMinute() -> Int {
        return Calendar.current.component(.minute, from: self)
    }
    
    func getHour() -> Int {
        return Calendar.current.component(.hour, from: self)
    }
    
    func getDay() -> Int {
        return Calendar.current.component(.day, from: self)
    }
    
    func getMonthName() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "LLLL"
        return formatter.string(from: self)
    }
    
    func getYear() -> Int {
        return Calendar.current.component(.year, from: self)
    }
    
    func getMonthAndYear() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "LLLL yyyy"
        return formatter.string(from: self)
    }
    
    func setTime(_ hour: Int, _ minute: Int, _ second: Int) -> Date {
        return self.setHour(hour).setMinute(minute).setSecond(second)
    }

    func sameDayAs(_ date: Date) -> Bool {
        return Calendar.current.isDate(self, inSameDayAs: date)
    }
    
    func sameMonthAs(_ date: Date) -> Bool {
        let calendar = Calendar.current
        let selfComponents = calendar.dateComponents([.year, .month], from: self)
        let otherComponents = calendar.dateComponents([.year, .month], from: date)
        return selfComponents.year == otherComponents.year && selfComponents.month == otherComponents.month
    }
    
    func dayOfWeek() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter.string(from: self)
    }
    
    func toISOString() -> String {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return isoFormatter.string(from: self)
    }
}
