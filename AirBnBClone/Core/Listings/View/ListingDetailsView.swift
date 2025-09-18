//
//  ListingDetailsView.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 08/09/2025.
//

import SwiftUI
import MapKit

struct ListingDetailsView: View {
    @Environment(\.dismiss) var dismiss
    let listing: Listing
    @State private var cameraPosition: MapCameraPosition
    
    init(listing: Listing) {
        self.listing = listing
        
        func getRegionLocation(_ name: String) -> CLLocationCoordinate2D {
            switch name {
            case "Los Angeles": return .losAngeles
            case "Miami": return .miami
            case "Lagos": return .lagos
            case "New York": return .newYork
            case "Bronx": return .bronx
            default: return .losAngeles
            }
        }
        
        let region = MKCoordinateRegion(
            center: getRegionLocation(listing.city),
            span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1))
        
        self._cameraPosition = State(initialValue: .region(region))
    }
    

    
    var body: some View {
        ScrollView {
            ZStack(alignment: .topLeading) {
                ListingImageCarouselView(listing: listing)
                    .frame(height: 320)
                
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.black)
                        .background(
                            Circle()
                                .foregroundStyle(.white)
                                .frame(width: 32,height: 32)
                        )
                        .padding(.vertical, 56)
                        .padding(.horizontal, 32)
                }
            }
            
            VStack(alignment: .leading,  spacing: 8) {
                Text(listing.title)
                    .font(.title)
                    .fontWeight(.semibold)
                
                VStack(alignment: .leading) {
                    HStack {
                        HStack(spacing: 2) {
                            Image(systemName: "star.fill")
                            
                            Text("\(listing.rating, specifier: "%.2f")")
                        }
                        
                        Text(" - ")
                        
                        Text("28 reviews")
                            .underline()
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.black)
                }
                
                Text("\(listing.city), \(listing.state)")
            }
            .font(.caption)
            .frame(maxWidth: .infinity,alignment: .leading)
            .padding(.leading)
            
            Divider()
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Entire \(listing.type.title) hosted by \(listing.ownerName)")
                        .font(.headline)
                        .frame(width: 200,alignment: .leading)
                    
                    HStack (spacing: 2){
                        Text("\(listing.numberOfGuests) guests - ")
                        Text("\(listing.numberOfBedrooms) bedrooms - ")
                        Text("\(listing.numberOfBeds) beds - ")
                        Text("\(listing.numberOfBathrooms) baths")
                    }
                    .font(.caption)
                }
                .frame(width: 300,alignment: .leading)
                
                Spacer()
                
                Image(listing.ownerImageUrl)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 64, height: 64)
                    .clipShape(Circle())
                
            }
            .padding()
            
            Divider()
            
            VStack {
                ForEach(listing.features, id: \.self){ feature in
                    HStack(spacing: 12){
                        Image(systemName: feature.imageName)
                        
                        VStack(alignment: .leading, spacing: 4){
                            Text(feature.title)
                                .font(.footnote)
                                .fontWeight(.semibold)
                            
                            Text(feature.subtitle)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                    }
                }
            }
            .padding()
            
            Divider()
            
            VStack(alignment: .leading, spacing: 16) {
                Text("Where you'll sleep")
                    .font(.headline)
                    //.frame(width: .infinity)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(1 ... listing.numberOfBedrooms, id: \.self) { bedroom in
                            VStack(alignment: .leading, spacing: 4) {
                                Image(systemName: "bed.double")
                                
                                Text("Bedroom \(bedroom)")
                                    .font(.footnote)
                                    .fontWeight(.semibold)
                            }
                            .frame(width: 132, height: 100, alignment: .leading)
//                            .padding(.vertical, 40)
                            .padding(.horizontal, 20)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(lineWidth: 1)
                                    .foregroundStyle(Color(.systemGray4))
                            }
                        }
                    }
                }
                .scrollTargetBehavior(.paging)
            }
            .padding()
            
            Divider()
            
            VStack (alignment: .leading, spacing: 16){
                Text("What this place offers")
                    .font(.headline)
                    
                
                ForEach (listing.amenities) { amenity in
                    HStack {
                        Image(systemName: amenity.imageName)
                            .frame(width: 32)
                        
                        Text(amenity.title)
                            .font(.footnote)
                        
                        Spacer()
                    }
                }
            }
            .padding()
            
            Divider()
            
            VStack (alignment: .leading, spacing: 16) {
                Text("Where you'll be")
                    .font(.headline)
                
                Map(position: $cameraPosition)
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .toolbar(.hidden, for: .tabBar)
        .ignoresSafeArea()
        .navigationTitle("")
        .toolbar(.hidden)
        .padding(.bottom, 64)
        .overlay(alignment: .bottom) {
            VStack {
                Divider()
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("$\(listing.pricePerNight)")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        Text("Total before taxes")
                            .font(.footnote)
                        
                        Text("Oct 15 - Oct 22")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .underline()
                    }
                    
                    Spacer()
                    
                    Button(action: { }) {
                        Text("Reserve")
                            .frame(width: 140, height: 44)
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .background(.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
                .padding(.horizontal, 32)
                .padding(.top)
            }
            .background(.white)
        }
    }
}

#Preview {
    ListingDetailsView(listing: DeveloperPreview.shared.listing[3])
}
