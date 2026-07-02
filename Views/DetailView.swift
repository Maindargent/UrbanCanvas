//
//  DetailView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 01/07/2026.
//

import SwiftUI

struct DetailView: View {
    let streetArt: StreetArt
    
    var body: some View {
        VStack(alignment: .leading){
                AsyncImage(url: URL(string: streetArt.image )) { image in
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(maxHeight: 275)
                        .clipped()
                } placeholder: {
                    Image("placeHolderImage")
                }
                Text(streetArt.name)
                    .font(.title)
                    .foregroundStyle(.secondOrange)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top   )
                Text(streetArt.description)
                    .padding(.horizontal)
                    .padding(.vertical, 2)

                HStack{
                    Text("Type :")
                        .bold()
                        .padding(.leading)
                    Text(streetArt.type.rawValue)
                }
                HStack{
                    Text("Condition :")
                        .bold()
                        .padding(.leading)
                    Text(streetArt.condition)
                }
                HStack{
                    Text("Date :")
                        .bold()
                        .padding(.leading)
                    Text(streetArt.date)
                }
                HStack{
                    Text("Auteur :")
                        .bold()
                        .padding(.leading)
                    Text(streetArt.auteur)
                }
                HStack{
                    Text("Localisation :")
                        .bold()
                        .padding(.leading)
                    Text(streetArt.adress)
                }
                HStack{
                    Text("(Latitude: \(streetArt.latitude), Longitude: \(streetArt.longitude))")
                        .padding(.leading)
                }
                MiniMapView(streetArt: streetArt)
                    .frame(width: 358, height: 157)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding()
                Spacer()
            }
            .ignoresSafeArea()
        }
    }


#Preview {
    DetailView(streetArt: streetArts[0])
}
