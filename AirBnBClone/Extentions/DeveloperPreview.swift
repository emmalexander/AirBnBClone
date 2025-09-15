//
//  DeveloperPreview.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 14/09/2025.
//

import Foundation

class DeveloperPreview {
    static let shared = DeveloperPreview()
    
    var listing: [Listing] = [
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            ownerName: "John Smith",
            ownerImageUrl: "male-profile",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            latitude: 25.7820,
            longitude: -80.8323,
            imageURLs: [ "listing-1", "listing-2", "listing-4", "listing-5" ],
            address: "123 Main Street",
            city: "Miami",
            state: "Florida",
            title: "Miami Villa",
            rating: 4.87,
            features: [.superHost, .selfCheckIn],
            amenities: [.wifi, .alarmSystem, .balcony, .tv, .laundry],
            type: .villa
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            ownerName: "John Smith",
            ownerImageUrl: "male-profile",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            latitude: 25.1820,
            longitude: -81.0323,
            imageURLs: [ "listing-1", "listing-2", "listing-3", "listing-5" ],
            address: "123 Main Street",
            city: "Miami",
            state: "Florida",
            title: "Miami Beach House",
            rating: 4.27,
            features: [.superHost, .selfCheckIn],
            amenities: [.wifi, .alarmSystem, .pool, .office, .laundry],
            type: .house
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            ownerName: "Steve Jobs",
            ownerImageUrl: "male-profile",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            latitude: 26.4820,
            longitude: -81.7323,
            imageURLs: [ "listing-1", "listing-2", "listing-3" ],
            address: "123 Main Street",
            city: "Miami",
            state: "Florida",
            title: "Beautiful Miami Home in downtown Brickell",
            rating: 4.47,
            features: [.superHost, .selfCheckIn],
            amenities: [.wifi, .pool, .balcony, .tv, .laundry],
            type: .apartment
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            ownerName: "Harry Styles",
            ownerImageUrl: "male-profile",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            latitude: 24.7820,
            longitude: -78.5323,
            imageURLs: [ "listing-3", "listing-4", "listing-5" ],
            address: "123 Main Street",
            city: "Los Angeles",
            state: "California",
            title: "Beautiful Los Angeles Home in Malibu",
            rating: 4.17,
            features: [.superHost, .selfCheckIn],
            amenities: [.wifi, .alarmSystem, .balcony, .tv, .laundry],
            type: .house
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            ownerName: "James Gunn",
            ownerImageUrl: "male-profile",
            numberOfBedrooms: 4,
            numberOfBathrooms: 3,
            numberOfGuests: 4,
            numberOfBeds: 4,
            pricePerNight: 567,
            latitude: 25.4820,
            longitude: -78.8323,
            imageURLs: [ "listing-1", "listing-2", "listing-4", "listing-5" ],
            address: "123 Main St",
            city: "Bronx",
            state: "New York",
            title: "Beautiful townhouse in the Bronx",
            rating: 4.57,
            features: [.superHost, .selfCheckIn],
            amenities: [.wifi, .tv, .laundry],
            type: .townHouse
        )
    ]
}
