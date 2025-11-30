//
//  EditStoryView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import SwiftUI
import CoreData

struct EditStoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    @ObservedObject var editingStory: Story
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if (editingStory.storyTitle != nil) {
                        TextField("Story Title", text: Binding($editingStory.storyTitle)!)
                            .disableAutocorrection(true)
                    }
                    
                    if (editingStory.logline != nil) {
                        TextField("Logline", text: Binding($editingStory.logline)!)
                            .disableAutocorrection(true)
                    }
                    
                    
                    if (editingStory.storyDesc != nil) {
                        TextEditor(text: Binding($editingStory.storyDesc)!)
                            .frame(minHeight: 500, alignment: .leading)
                    }
                }
            }
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        updateStory(viewContext: viewContext, updatedTitle: editingStory.storyTitle ?? "", updatedLogline: editingStory.logline ?? "", updatedDesc: editingStory.storyDesc ?? "")
                        dismiss()
                    } label: {
                        Text("Done")
                    }
                }
            })
        }
    }
}

private func updateStory(viewContext: NSManagedObjectContext, updatedTitle: String, updatedLogline: String, updatedDesc: String) {
    let currentDate = Date()
    let _ = print("Update story! \(currentDate)")
    
    do {
        try viewContext.save()
    } catch {
        // Replace this implementation with code to handle the error appropriately.
        // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
        let nsError = error as NSError
        fatalError("Unresolved error in NewStoryView \(nsError), \(nsError.userInfo)")
    }
}

#Preview {
    let previewContext = PersistenceController.preview.container.viewContext
    
    var sampleStory = Story(context: previewContext)
    sampleStory.storyTitle = "Sample Story"
    sampleStory.logline = "A one sentence description"
    sampleStory.storyDesc = "A general description here"
    
    return NavigationStack {
        EditStoryView(editingStory: sampleStory)
    }
}
