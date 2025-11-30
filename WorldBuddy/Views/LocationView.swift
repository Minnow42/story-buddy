//
//  LocationView.swift
//  WorldBuddy
//
//  Created by Kellie Stein on 5/1/25.
//

import SwiftUI

struct LocationView: View {
    @State private var locationName: String = ""
    @State private var locationDesc: String = "A description of the location in a text editor that is large"
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack{
                    TextField("Location Name", text: $locationName)
                        .disableAutocorrection(true)
                    
                    Divider()
                    
                    TextEditor(text: $locationDesc)
                        .frame(minHeight: 500, alignment: .leading)
                    
                    Divider()
                }.padding()
                
            }.navigationTitle("My Location")
        }
    }
}

#Preview {
    LocationView()
}
