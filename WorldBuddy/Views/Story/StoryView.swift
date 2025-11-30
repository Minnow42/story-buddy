//
//  StoryView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import SwiftUI

struct StoryView: View {
    @Environment(\.dismiss) var dismiss
    @State private var isEditing = false
    @ObservedObject var myStory: Story
    
    var body: some View {
        NavigationStack{
            List{
                Section (header: Text("Story")) {
                    Text(myStory.storyTitle ?? "No Title")
                    Text(myStory.logline ?? "No Logline")
                    Text(myStory.storyDesc ?? "No description")
                }
                
            }.navigationTitle(myStory.storyTitle ?? "No Title")
                .toolbar(content: {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Edit") {
                            isEditing = true
                        }
                    }
                })
        }.sheet(isPresented: $isEditing, content: {
            NavigationStack {
                EditStoryView(editingStory: myStory)
                    .navigationTitle(myStory.storyTitle ?? "No Title")
            }
        })
    }
}

#Preview {
    let previewContext = PersistenceController.preview.container.viewContext
    
    var sampleStory = Story(context: previewContext)
    sampleStory.storyTitle = "Sample Story"
    sampleStory.logline = "A one sentence description"
    sampleStory.storyDesc = "A general description here"
    
    return NavigationStack {
        StoryView(myStory: sampleStory)
    }
}
