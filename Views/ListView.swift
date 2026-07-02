//
//  ListView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 01/07/2026.
//

import SwiftUI

struct ListView: View {
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading) {
//                Text("Liste des Street arts")
//                    .font(.system(size:24))
//                    .bold()
//                    .padding(.horizontal)
                List(streetArts, id: \.self) { StreetArt in
                    HStack{
                        NavigationLink(destination: DetailView(streetArt: StreetArt)) {
                            AsyncImage(url: URL(string: StreetArt.image ))
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                            VStack(alignment: .leading){
                                Text(StreetArt.name)
                                HStack{
                                    Image(systemName: "mappin.circle.fill")
                                        .foregroundStyle(.secondText)
                                    Text(StreetArt.city)
                                        .foregroundStyle(.secondText)
                                }
                            }
                        }
                    }
                    .navigationTitle("Liste des Street arts")
                }
            }
            //        .padding()
        }
    }
}
#Preview {
    ListView()
}
