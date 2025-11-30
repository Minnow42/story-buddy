//
//  StoryListView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import SwiftUI
import CoreData

struct StoryListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @StateObject private var viewModel: StoryFetcher
    
    @State private var showAddSheet = false
    
    init() {
            // A common pattern for initializing StateObject with a dependency
            let context = PersistenceController.shared.container.viewContext
            _viewModel = StateObject(wrappedValue: StoryFetcher(context: context))
        }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.stories, id: \.self) { story in
                    NavigationLink {
                        StoryView(myStory: story)
                    } label: {
                        Text(story.storyTitle ?? "Unknown Title")
                    }
                }
                .onDelete(perform: viewModel.deleteStory)
                //.onMove(perform: moveItems)
            }
            .navigationTitle("Story List")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button {
                        showAddSheet.toggle()
                    } label: {
                        Label("New Story", systemImage: "plus")
                    }
                }
            }
            Text("Tab bar here?")
        }
        .sheet(isPresented: $showAddSheet, content: {
            NewStoryView()
        })
    }
}

#Preview {
    StoryListView()
}
