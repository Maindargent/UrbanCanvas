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
        let streetArts: [StreetArt]
    
        var body: some View {
            Map(position: $cameraPosition) {
                ForEach(streetArts) { art  in
                    Annotation(art.name,
                               coordinate: CLLocationCoordinate2D( latitude: art.latitude, longitude: art.longitude)){
                        AsyncImage(url: URL(string: art.image)) {image in image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
                    }
                }
            }
            .onAppear(){
                let marseille = CLLocationCoordinate2D(latitude: 43.300000, longitude: 5.400000)
                let marseilleSpan = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.12)
                let marseilleRegion = MKCoordinateRegion(center: marseille, span: marseilleSpan)
                cameraPosition = .region(marseilleRegion)
            }
            }
        }

    


#Preview {
    MapView(streetArts: streetArts)
}
