//
//  WorldView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 3/2/25.
//

import SwiftUI

struct WorldView: View {
    @Environment(\.dismiss) var dismiss
    @State private var isEditing = false
    @ObservedObject var myWorld: World
    
    var body: some View {
        NavigationStack{
            List{
                Section (header: Text("World Data")) {
                    Text(myWorld.worldName ?? "No Name")
                    Text(myWorld.worldDesc ?? "No Description")
                }
                
            }.navigationTitle(myWorld.worldName ?? "No Name")
                .toolbar(content: {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Edit") {
                            isEditing = true
                        }
                    }
                })
        }.sheet(isPresented: $isEditing, content: {
            NavigationStack {
                EditWorldView(editingWorld: myWorld)
                    .navigationTitle(myWorld.worldName ?? "No Name")
            }
        })
    }
    
}

#Preview {
    let previewContext = PersistenceController.preview.container.viewContext
    
    var sampleWorld = World(context: previewContext)
    sampleWorld.worldName = "Sample World"
    sampleWorld.worldDesc = "A description here"
    
    return NavigationStack {
        WorldView(myWorld: sampleWorld)
    }
}
