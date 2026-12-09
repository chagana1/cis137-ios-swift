//
//  com_Ajay_Chagan_Assignment16App.swift
//  com.Ajay_Chagan_Assignment16
//  Ajay Chagan Assigment 16
//  Created by cisstudent on 12/7/26.
//
import SwiftData
import SwiftUI

@main
struct com_Ajay_Chagan_Assignment16App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Person.self)
    }
}
