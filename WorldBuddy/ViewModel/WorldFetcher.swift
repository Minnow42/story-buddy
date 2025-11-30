//
//  WorldFetcher.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import Foundation
import CoreData

class WorldFetcher: ObservableObject {
   @Published var worlds = [World]()
    private var context: NSManagedObjectContext
    
//    @FetchRequest(
//        sortDescriptors: [NSSortDescriptor(keyPath: \World.worldName, ascending: true)],
//        animation: .default)
//    private var worlds: FetchedResults<World>
    
    init(context: NSManagedObjectContext) {
        self.context = context
        fetchWorlds()
    }
    
    func fetchWorlds() {
        let worldsRequest: NSFetchRequest<World> = World.fetchRequest()
        
        do {
            worlds = try context.fetch(worldsRequest)
        } catch {
            print("Error fetching Worlds! \(error.localizedDescription)")
        }
    }
    
    func addWorld(name: String, desc: String) {
        let newWorld = World(context: context)
        newWorld.worldName = name
        newWorld.worldDesc = desc
        saveContext()
    }
    
    func deleteWorld(offsets: IndexSet) {
        offsets.forEach { index in
            let world = worlds[index]
            context.delete(world)
        }
        saveContext()
    }
    
    private func saveContext() {
            do {
                try context.save()
                fetchWorlds() // Re-fetch to update the published property and the view
            } catch {
                print("Error saving World context: \(error.localizedDescription)")
            }
        }
}
