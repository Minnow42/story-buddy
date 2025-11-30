//
//  WorldListView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 11/29/25.
//

import SwiftUI

struct WorldListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @State private var showAddSheet = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(worlds) { world in
                    NavigationLink {
                        WorldView(myWorld: world)
                    } label: {
                        Text(world.worldName ?? "Unknown")
                    }
                }
                .onDelete(perform: deleteItems)
                //.onMove(perform: moveItems)
            }
            .navigationTitle("World List")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button {
                        showAddSheet.toggle()
                    } label: {
                        Label("New World", systemImage: "plus")
                    }
                }
            }
            Text("Tab bar here?")
        }
        .sheet(isPresented: $showAddSheet, content: {
            NewWorldView()
        })
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { worlds[$0] }.forEach(viewContext.delete)

            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error in deleteItems \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

#Preview {
    WorldListView()
}
