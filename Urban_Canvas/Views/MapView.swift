//
//  MapView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 02/07/2026.
//

import SwiftUI
import MapKit

struct MapView: View {
    
    @State private var cameraPosition: MapCameraPosition = .automatic
    @State private var selectedArt: StreetArt? = nil
    @State private var sheetDetent: PresentationDetent = .height(80)
    let streetArts: [StreetArt]
    
    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(streetArts) { art  in
                Annotation(art.name,
                           coordinate: CLLocationCoordinate2D( latitude: art.latitude, longitude: art.longitude)){
                    Button{
                        selectedArt = art
                    } label: {
                        ZStack{
                            Circle()
                                .fill(.white)
                                .frame(width: 40, height: 40)
                            Circle()
                                .fill(LinearGradient(gradient: Gradient(colors: [.secondOrange, .mainOrange]), startPoint: .top, endPoint: .bottom))
                                .frame(width: 30, height: 30)
                            Image(systemName: "mappin")
                                .foregroundStyle(.white)
                        }
                        
                    }
                }
            }
        }
        .onAppear(){
            let marseille = CLLocationCoordinate2D(latitude: 43.300000, longitude: 5.400000)
            let marseilleSpan = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.12)
            let marseilleRegion = MKCoordinateRegion(center: marseille, span: marseilleSpan)
            cameraPosition = .region(marseilleRegion)
        }
        .sheet(item: $selectedArt) { art in
            BottomSheetView(sheetDetent: $sheetDetent, selectedArt: $selectedArt, streetArt: art)
                .presentationDetents([.height(80), .height(389), .large])
        }
    }
    
    
}

#Preview {
    MapView(streetArts: streetArts)
}
