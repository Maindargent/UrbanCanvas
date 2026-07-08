//
//  MissionView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 06/07/2026.
//

import SwiftUI

struct MissionView: View {
    @State private var selectedArt: StreetArt?
    
    var body: some View {
            VStack{
                
                VStack{
                    ScrollView{
                    ForEach(streetArts, id: \.self) { art in
                        AsyncImage(url: URL(string: art.image)) { image in image
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: 300, maxHeight: 275)
                                .cornerRadius(20)
                                .clipped()
                                .allowsHitTesting(false)
                        } placeholder: {
                            Image("placeHolderImage")
                        }
                        .padding(30)
                        HStack{
                            Image(systemName: "checkmark.seal")
//                            NavigationLink{
//                                Button {
//                                    selectedArt = art
//                                }
//                            } label: {
//                                Text("Détail")
//                                    .font(.subheadline)
//                                    .bold()
//                                    .padding(.horizontal, 35)
//                                    .padding(.vertical, 5)
//                                    .background(.secondOrange)
//                                    .cornerRadius(20)
//                                    .foregroundStyle(.white)
//                                    .padding(.vertical, 10)
//                            }
                            Image(systemName: "checkmark.seal.fill")
                        }
                    }
//                        HStack{
//                        }
//                        .frame(width: .infinity, height: 10)
//                        .background(.backgroundGray)
                }
                    .frame(height: .infinity)
             //   .frame(width: 300, height: 350)

                .padding(.bottom, 50)
                .background(.white)
                .cornerRadius(20)
            }
            .frame(maxWidth: .infinity)
        }
        .background(.backgroundGray)
    }
}

#Preview {
    MissionView()
}

