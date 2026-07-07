//
//  AuthorView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 06/07/2026.
//

import SwiftUI

struct AuthorView: View {
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(Authors, id: \.self) { Author in
                    VStack{
                        AsyncImage(url: URL(string: Author.image )) { image in
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(maxHeight: 275)
                                .clipped()
                                .allowsHitTesting(false)
                        } placeholder: {
                            Image("placeHolderImage")
                        }
                        .scaledToFill()
                        .frame(width: 65, height: 65)
                        .clipShape(Circle())
                        .padding(.top)
                        Text(Author.name)
                            .font(.title2)
                            .foregroundStyle(.secondOrange)
                            .padding(8)
                        HStack{
                            Text("Age :")
                                .bold()
                            Text(Author.age)
                        }
                        .font(.subheadline)
                        HStack{
                            Text("Origines :")
                                .bold()
                            Text(Author.nationality)
                        }
                        .font(.subheadline)
//                        .multilineTextAlignment(.center)
//                        .lineLimit(2)
                        HStack{
                            Text("Style :")
                                .bold()
                            Text(Author.style.rawValue)
                        }
                        .font(.subheadline)
                        .padding(.bottom, 25)
                        Button {
                            if let url = URL(string: Author.webSite) {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            Text("Site Web")
                                .font(.subheadline)
                                .bold()
                                .padding(.horizontal, 35)
                                .padding(.vertical, 5)
                                .background(.secondOrange)
                                .cornerRadius(20)
                                .foregroundStyle(.white)
                                .padding(.vertical, 10)
                        }
                    }
                    .frame(width: 145, height: 235)
                    .padding()
                    .background(.white)
                    .cornerRadius(20)
                }
            }
            .padding(.horizontal)
        }
        .background(.backgroundGray)
    }
}

#Preview {
    AuthorView()
}
