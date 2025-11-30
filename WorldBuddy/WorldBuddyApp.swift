//
//  WorldBuddyApp.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 1/19/25.
//

import SwiftUI

@main
struct WorldBuddyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
