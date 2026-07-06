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
        NavigationStack {
            VStack(alignment: .leading) {
                //                    ButtonMenuView(selectedType: $selectedType, selectedMode: $selectedMode)
                if selectedMode == .list {
                    List(filteredStreetArts) { art in
                        NavigationLink(destination: DetailView(streetArt: art)) {
                            HStack{
                                AsyncImage(url: URL(string: art.image )) { image in
                                    image
                                } placeholder: {
                                    Image("placeHolderImage")
                                }
                                .scaledToFill()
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
                    .navigationTitle("Liste des Street arts")
                } else {
                    MapView(streetArts: filteredStreetArts)
                }
            }
            .toolbar{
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
    }
}


#Preview {
    ListView()
}

//TabView {
//            ContentView()
//                .tabItem {
//                    Label("Menu", systemImage: "list.dash")
//                }
//
//            AuthorView()
//                .tabItem {
//                    Label("Order", systemImage: "square.and.pencil")
//                }
//        }
