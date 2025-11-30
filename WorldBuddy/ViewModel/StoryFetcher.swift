//
//  StoryFetcher.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import Foundation
import CoreData

class StoryFetcher: ObservableObject {
   @Published var stories = [Story]()
    private var context: NSManagedObjectContext
    
//    @FetchRequest(
//        sortDescriptors: [NSSortDescriptor(keyPath: \Story.storyTitle, ascending: true)],
//        animation: .default)
//    private var stories: FetchedResults<Story>
    
    init(context: NSManagedObjectContext) {
        self.context = context
        fetchStories()
    }
    
    func fetchStories() {
        let storiesRequest: NSFetchRequest<Story> = Story.fetchRequest()
        
        do {
            stories = try context.fetch(storiesRequest)
        } catch {
            print("Error fetching Stories! \(error.localizedDescription)")
        }
    }
    
    func addStory(storyTitle: String, logline: String, desc: String) {
        let newStory = Story(context: context)
        newStory.storyTitle = storyTitle
        newStory.logline = logline
        newStory.storyDesc = desc
        saveContext()
    }
    
    func deleteStory(offsets: IndexSet) {
        offsets.forEach { index in
            let story = stories[index]
            context.delete(story)
        }
        saveContext()
    }
    
    private func saveContext() {
            do {
                try context.save()
                fetchStories() // Re-fetch to update the published property and the view
            } catch {
                print("Error saving Story context: \(error.localizedDescription)")
            }
        }
}
