//
//  ContentView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 1/19/25.
//

import SwiftUI
import CoreData

struct ContentView: View {

    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        Text("HI")
    }

}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
