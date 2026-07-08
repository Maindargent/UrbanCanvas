//
//  ContentView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 01/07/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ListView()
                .tabItem {
                    Label("Oeuvres", systemImage: "photo.artframe.circle")
                        .environment(\.symbolVariants, .none)
                }
            AuthorView()
                .tabItem {
                    Label("Auteurs", systemImage: "person.circle")
                        .environment(\.symbolVariants, .none)
                }
        }
        .tint(.secondOrange)
    }
}

#Preview {
    ContentView()
}
