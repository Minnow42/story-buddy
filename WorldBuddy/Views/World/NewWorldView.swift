//
//  NewWorldView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 9/28/25.
//

import SwiftUI
import CoreData

struct NewWorldView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    @State private var createWorldName: String = ""
    @State private var createWorldDesc: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                TextField("World Name", text: $createWorldName)
                    .disableAutocorrection(true)
                
                ZStack(alignment: .topLeading) {
                    
                    if createWorldDesc.isEmpty {
                        Text("World description...")
                            .padding(.top, 4)
                            .foregroundStyle(.gray)
                    }

                    TextEditor(text: $createWorldDesc)
                        .frame(minHeight: 200, maxHeight:300, alignment: .leading)
                }

            }
            .navigationTitle("New World")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        saveWorld(viewContext: viewContext, newName: createWorldName, newDesc: createWorldDesc)
                        dismiss()
                    }.disabled(self.createWorldName.isEmpty)
                }
            })
        }

    }
}

private func saveWorld(viewContext: NSManagedObjectContext, newName: String, newDesc: String) {
    let currentDate = Date()
    let _ = print("Save! \(currentDate)")
        let newWorld = World(context: viewContext)
        newWorld.setValue(newName, forKey: "worldName")
        newWorld.setValue(newDesc, forKey: "worldDesc")
    // Huh???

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
    NewWorldView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
