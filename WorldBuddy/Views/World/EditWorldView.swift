//
//  EditWorldView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 9/29/25.
//

import SwiftUI
import CoreData

struct EditWorldView: View {

    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    @ObservedObject var editingWorld: World
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if (editingWorld.worldName != nil) {
                        TextField("World Name", text: Binding($editingWorld.worldName)!)
                            .disableAutocorrection(true)
                    }
                    
                    
                    if (editingWorld.worldDesc != nil) {
                        TextEditor(text: Binding($editingWorld.worldDesc)!)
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
                        updateWorld(viewContext: viewContext, updatedName: editingWorld.worldName ?? "", updatedDesc: editingWorld.worldDesc ?? "")
                        dismiss()
                    } label: {
                        Text("Done")
                    }
                }
            })
        }
    }
}

private func updateWorld(viewContext: NSManagedObjectContext, updatedName: String, updatedDesc: String) {
    let currentDate = Date()
    let _ = print("Update world! \(currentDate)")
    
    do {
        try viewContext.save()
    } catch {
        // Replace this implementation with code to handle the error appropriately.
        // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
        let nsError = error as NSError
        fatalError("Unresolved error in NewWorldView \(nsError), \(nsError.userInfo)")
    }
}

#Preview {
    let previewContext = PersistenceController.preview.container.viewContext
    
    let sampleWorld = World(context: previewContext)
    sampleWorld.worldName = "Editing Title"
    sampleWorld.worldDesc = "Editing description"
    
    return NavigationStack {
        EditWorldView(editingWorld: sampleWorld)
    }
}
