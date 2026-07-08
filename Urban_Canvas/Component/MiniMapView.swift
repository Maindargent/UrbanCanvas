//
//  MiniMapView.swift
//  Urban_Canvas
//
//  Created by Apprenant 87 on 02/07/2026.
//

import SwiftUI
import MapKit

struct MiniMapView: View {
    @State private var cameraPosition: MapCameraPosition = .automatic
    let streetArt: StreetArt
    var body: some View {
        Map(position: $cameraPosition) {
            Annotation(streetArt.name,
                   coordinate: CLLocationCoordinate2D( latitude: streetArt.latitude, longitude: streetArt.longitude)){
                AsyncImage(url: URL(string: streetArt.image)) {image in image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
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
    MiniMapView(streetArt: streetArts[0])
}
