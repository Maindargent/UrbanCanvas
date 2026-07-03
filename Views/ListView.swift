//
//  ListView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 01/07/2026.
//

import SwiftUI

struct ListView: View {
    @State private var selectedMode: ViewMode = .list
    @State private var selectedType: ArtType = .tous
    
    var filteredStreetArts: [StreetArt] {
        if selectedType == .tous {
            return streetArts
        } else {
            return streetArts.filter { $0.type == selectedType }
        }
    }
    var body: some View {
        ZStack(alignment: .topTrailing) {
            NavigationStack {
                VStack(alignment: .leading) {
                    ButtonMenuView(selectedType: $selectedType, selectedMode: $selectedMode)
                    List(filteredStreetArts) { art in
                        NavigationLink(destination: DetailView(streetArt: art)) {
                            HStack{
                                AsyncImage(url: URL(string: art.image ))
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                                VStack(alignment: .leading){
                                    Text(art.name)
                                    HStack{
                                        Image(systemName: "mappin.circle.fill")
                                            .foregroundStyle(.secondText)
                                        Text(art.city)
                                            .foregroundStyle(.secondText)
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Liste des Street arts")
            }
                
        }
    }
}
#Preview {
    ListView()
}

