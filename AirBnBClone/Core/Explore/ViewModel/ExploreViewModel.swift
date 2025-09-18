//
//  ExploreViewModel.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 14/09/2025.
//

import Foundation

class ExploreViewModel: ObservableObject {
    @Published var listings = [Listing]()
    @Published var searchLocation: String = ""
    private var service: ExploreService
    private var listingsCopy = [Listing]()
    
    init(service: ExploreService){
        self.service = service
        
        Task { await self.fetchListings() }
    }
    
    func fetchListings() async {
        do {
            self.listings = try await service.fetchListings()
            self.listingsCopy = self.listings
        } catch {
            print("DEBUG: Could not fetch listings: \(error.localizedDescription)")
        }
    }
    
    func updateListings() {
        let filteredListings = listings.filter {
            $0.city.lowercased().contains(searchLocation.lowercased()) ||
            $0.state.lowercased().contains(searchLocation.lowercased())
        }
        
        listings = searchLocation.isEmpty ? listingsCopy : filteredListings
    }
}
