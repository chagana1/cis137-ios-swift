//
//  ContentView.swift
//  com.Ajay_Chagan_Assignment13
//
//  Created by cisstudent on 11/27/26.
//

import SwiftUI

struct AnimalsView: View {
    @State var animal = "tortoise"
    var body: some View {
        VStack (){
            Text("This is my Animal List Long Press List:").font(.title)
                .contextMenu {
                Button(action: {
                    self.animal = "tortoise"
                }) {
                    Text("Tortoise")
                }
                Button(action: {
                    self.animal = "lizard"
                }) {
                    Text("Lizard")
                }
            }
            if (animal == "tortoise") {
                Image(systemName: "tortoise")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }
            else if (animal == "lizard") {
                Image(systemName: "lizard")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }
        }
    }
}

struct FlowerView: View {
    var body: some View {
        VStack (){
            Text("This is my Flowers List")
            Image(systemName: "camera.macro")
        }
    }
}

struct ContentView: View {
    var body: some View {
        AnimalsView().tabItem {
            Image(systemName: "pawprint")
            Text("Animals")
        FlowerView().tabItem {
            Image(systemName:"camera.mmacro")
            Text("Flowers")
            }
        }
    }
}

#Preview {
    ContentView()
}
