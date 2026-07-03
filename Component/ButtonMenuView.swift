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
    @Binding var selectedMode: ViewMode
    var body: some View {
//        NavigationStack{
            HStack {
                //            Picker("carte", selection: $selectedMode){
                //                ForEach(ViewMode.allCases) { Mode in
                //                    Text(Mode.rawValue).tag(Mode)
                //                }
                //            }
                Picker("Mode affichage", selection: $selectedMode) {
                    Text("Liste").tag(ViewMode.list)
                    Text("Carte").tag(ViewMode.map)
                }
                .pickerStyle(.segmented)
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
    ButtonMenuView(selectedType: .constant(.tous), selectedMode: .constant(.list))
}
