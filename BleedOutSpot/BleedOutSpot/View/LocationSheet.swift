//
//  LocationSheet.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/29/26.
//

import SwiftUI
import MapKit
import ModelPaints

struct LocationSheet: View {
    let name: String
    let coordinate: CLLocationCoordinate2D
    
    var coordinateString: String {
        let lat = coordinate.latitude
        let lon = coordinate.longitude
        
        return String(format: "%.4f° %@, %.4f° %@",
                      abs(lat), lat >= 0 ? "N" : "S",
                      abs(lon), lon >= 0 ? "E" : "W")
    }
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    
    var body: some View {
        VStack(spacing: 0) {
            // Drag handle
            Capsule()
                .fill(Color.mapRoad)
                .frame(width: 44, height: 5)
                .padding(.top, 10)
                .padding(.bottom, 14)
            
            header
            
            map
                .padding(.top, 14)
            
            openButton
                .padding(.top, 14)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .fontDesign(.serif)
        .presentationDetents([.fraction(0.9)])
        .presentationDragIndicator(.hidden)
        .presentationCornerRadius(24)
        .presentationBackground {
            // The road color peeks out above the parchment as a top border
            Color.parchment
                .padding(.top, 2)
                .background(Color.mapRoad)
        }
    }
    
    var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.title.bold())
                    .foregroundStyle(Color.ink)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                
                Text(coordinateString)
                    .font(.subheadline)
                    .foregroundStyle(Color.fadedInk)
            }
            
            Spacer()
            
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.title3.bold())
                    .foregroundStyle(Color.ink)
                    .frame(width: 44, height: 44)
            }
            .accessibilityIdentifier(Accessibility.LocationSheet.closeButton)
        }
    }
    
    var map: some View {
        let region = MKCoordinateRegion(center: coordinate,
                                        latitudinalMeters: 500,
                                        longitudinalMeters: 500)
        
        return Map(initialPosition: .region(region)) {
            Marker(name, coordinate: coordinate)
                .tint(Color.khorneRed)
        }
    }
    
    var openButton: some View {
        Button(action: openInMaps) {
            Text("OPEN IN MAPS")
                .font(.subheadline.bold())
                .tracking(1)
                .foregroundStyle(Color.screamingSkull)
                .frame(maxWidth: .infinity, minHeight: 52)
                .background(Color.khorneRed, in: .rect(cornerRadius: 4))
                .overlay {
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.pinOutline, lineWidth: 2)
                }
        }
        .accessibilityIdentifier(Accessibility.LocationSheet.openInMapsButton)
    }
    
    private func openInMaps() {
        var components = URLComponents(string: "https://maps.apple.com/")
        components?.queryItems = [URLQueryItem(name: "q", value: name)]
        
        if let url = components?.url {
            openURL(url)
        }
    }
}

#Preview {
    let coordinate = CLLocationCoordinate2D(latitude: 47.6205,
                                            longitude: -122.3493)
    Color.black
        .ignoresSafeArea()
        .sheet(isPresented: .constant(true)) {
            LocationSheet(name: "The Weeping Stairwell",
                          coordinate: coordinate)
        }
}
