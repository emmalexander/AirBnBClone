//
//  Listing.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 14/09/2025.
//

import Foundation

struct Listing: Codable, Identifiable, Hashable {
    let id: String
    let ownerUid: String
    let ownerName: String
    let ownerImageUrl: String
    let numberOfBedrooms: Int
    let numberOfBathrooms: Int
    let numberOfGuests: Int
    let numberOfBeds: Int
    var pricePerNight: Int
    let latitude: Double
    let longitude: Double
    var imageURLs: [String]
    let address: String
    let city: String
    let state: String
    let title: String
    var rating: Double
    var features: [ListingFeatures]
    var amenities: [ListingAmenities]
    let type: ListingType
}

enum ListingFeatures: Int, Codable, Identifiable, Hashable {
    case selfCheckIn
    case superHost
    
    var title: String {
        switch self {
        case .selfCheckIn: return "Self Check In"
        case .superHost: return "Super Host"
        }
    }
    
    var imageName: String {
        switch self {
        case .selfCheckIn: return "door.left.hand.open"
        case .superHost: return "medal"
        }
    }
    
    var subtitle: String {
        switch self {
        case .selfCheckIn: return "Check yourself in with the keypad"
        case .superHost: return "Super Hosts are experienced hosts who have consistently received positive reviews from their guests"
        }
    }
    
    
    var id: Int { return self.rawValue }
}

enum ListingAmenities: Int, Codable, Identifiable, Hashable {
    case pool
    case kitchen
    case laundry
    case tv
    case wifi
    case office
    case balcony
    case alarmSystem
    
    var title: String {
        switch self {
        case .pool: return "Pool"
        case .kitchen: return "Kitchen"
        case .laundry: return "Laundry"
        case .tv: return "TV"
        case .wifi: return "Wifi"
        case .office: return "Office"
        case .balcony: return "Balcony"
        case .alarmSystem: return "Alarm System"
        }
    }
    
    var imageName: String {
        switch self {
        case .pool: return "figure.pool.swim"
        case .kitchen: return "fork.knife"
        case .laundry: return "washer"
        case .tv: return "tv"
        case .wifi: return "wifi"
        case .office: return "pencil.and.ruler.fill"
        case .balcony: return "building"
        case .alarmSystem: return "checkerboard.shield"
        }
    }
    
    var id: Int { return self.rawValue }
}

enum ListingType: Int, Codable, Identifiable, Hashable {
    case apartment
    case house
    case townHouse
    case villa
    
    var title: String {
        switch self {
        case .apartment: return "Apartment"
        case .house: return "House"
        case .townHouse: return "Town House"
        case .villa: return "Villa"
        }
    }
    
    var id: Int { return self.rawValue }
}
