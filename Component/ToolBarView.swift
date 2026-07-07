//
//  ToolBarView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 07/07/2026.
//

import SwiftUI

struct ToolBarView: ToolbarContent {
    @Binding var selectedMode: ViewMode
    @Binding var selectedType: ArtType
    
    var body: some ToolbarContent {
        
        ToolbarItem(placement: .topBarLeading) {
            Picker("affichage", selection: $selectedMode) {
                Text("Liste").tag(ViewMode.list)
                Text("Carte").tag(ViewMode.map)
            }
            .frame(width: 300)
            .pickerStyle(.segmented)
        }
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                ForEach(ArtType.allCases, id: \.self) { type in
                    Button(type.rawValue) {
                        selectedType = type
                    }
                }
            } label: {
                Image(systemName: "line.3.horizontal.decrease.circle")
            }
            
        }
    }
}

//    #Preview {
//        ToolBarView()
//    }
