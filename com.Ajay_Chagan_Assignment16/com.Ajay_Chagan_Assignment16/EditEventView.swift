//
//  EditEventView.swift
//  com.Ajay_Chagan_Assignment16
//  Ajay Chagan Assigment 16
//  Created by cisstudent on 12/8/26.
//
import SwiftUI
import SwiftData

struct EditEventView: View {
    @Bindable var event: Event

    var body: some View {
        Form {
            TextField("Name of event", text: $event.name)
            TextField("Location", text: $event.location)
        }
        .navigationTitle("Edit Event")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    do {
        let previewer = try Previewer()
        return EditEventView(event: previewer.event)
            .modelContainer(previewer.container)
    } catch {
        return Text("Failed to create preview")
    }
}







//import SwiftUI
//
//struct EditEventView: View {
//    @Bindable var event: Event
//    var body: some View {
//        Form {
//            TextField("Name of event", text: $event.name)
//            TextField("Location", text: $event.location)
//        }
//        .navigationTitle("Edit Event")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//}
//
//#Preview {
//    do {
//        let previewer = try Previewer()
//        
//        EditEventView(event: previewer.event, navigationPath: .constant(NavigationPath()))
//            .modelContainer(previewer.container)
//    } catch {
//        Text("Failed to create preview")
//    }
//}
