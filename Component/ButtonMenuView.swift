//
//  ButtonMenuView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 02/07/2026.
//
//
import SwiftUI

struct ButtonMenuView: View {
    @Binding var selectedType: ArtType
    var body: some View {
        HStack {
            Spacer()
            Menu{
                ForEach(ArtType.allCases, id: \.self) { type in
                    Button(type.rawValue){
                        selectedType = type
                    }
                }
            } label: { Image(systemName:"line.3.horizontal.decrease.circle")
                    .font(.title)
                    .foregroundStyle(.black)
                    .padding(.horizontal)
                    .clipShape(Circle())
                    .shadow(radius: 3)
            }
        }
    }
}

#Preview {
    ButtonMenuView(selectedType: .constant(.tous))
}
