//
//  Preview.swift
//  com.Ajay_Chagan_Assignment16
//  Ajay Chagan Assigment 16
//  Created by cisstudent on 12/8/26.
//

import Foundation
import SwiftData

@MainActor
struct Previewer {
    let container: ModelContainer
    let event: Event
    let person: Person
    
    init() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try ModelContainer(for: Person.self, configurations: config)
        
        event = Event(name: "Dimension Jump", location: "Nottingham")
        person = Person(name: "Dave Listter", emailAddress: "dave@lister.com", details: "", metAt: event)
        
        container.mainContext.insert(person)
    }
}
