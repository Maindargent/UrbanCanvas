//
//  BottomSheetView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 05/07/2026.
//


import SwiftUI
import MapKit

struct BottomSheetView: View {
        @Binding var sheetDetent: PresentationDetent
        @Binding var selectedArt: StreetArt?
        let streetArt: StreetArt
        
        var body: some View {
            NavigationStack{
                VStack{
                    HStack{
                        Button{
                            selectedArt = nil
                        } label: {
                            ZStack{
                                Circle()
                                    .fill(.backgroundGray)
                                    .frame(width: 50, height: 50)
                                Image(systemName: "xmark")
                                    .foregroundStyle(.black)
                            }
                        }
                        Spacer()
                        Text(streetArt.name)
                            .bold()
                        Spacer()
                        NavigationLink(destination: DetailView(streetArt: streetArt)) {
                            ZStack{
                                Circle()
                                    .fill(.secondOrange)
                                    .frame(width: 50, height: 50)
                                Image(systemName: "arrow.right")
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                    .padding(.horizontal)
                    AsyncImage(url: URL(string: streetArt.image )) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(maxHeight: 179)
                            .clipped()
                            .allowsHitTesting(false)
                    } placeholder: {
                        Image("placeHolderImage")
                    }
                    Text(streetArt.description)
                        .padding()
                }
            }
        }
    }
