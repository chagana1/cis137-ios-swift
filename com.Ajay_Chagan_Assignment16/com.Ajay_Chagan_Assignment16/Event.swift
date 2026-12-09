//
//  Event.swift
//  com.Ajay_Chagan_Assignment16
//  Ajay Chagan Assigment 16
//  Created by cisstudent on 12/8/26.
//

import Foundation
import SwiftData

@Model
class Event {
    var name: String
    var location: String
    var people = [Person]()
    
    init(name: String, location: String) {
        self.name = name
        self.location = location
    }
}
