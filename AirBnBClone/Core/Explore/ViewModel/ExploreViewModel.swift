//
//  ExploreViewModel.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 14/09/2025.
//

import Foundation

class ExploreViewModel: ObservableObject {
    @Published var listings = [Listing]()
    private var service: ExploreService
    
    init(service: ExploreService){
        self.service = service
        
        Task { await self.fetchListings() }
    }
    
    func fetchListings() async{
        do {
            self.listings = try await service.fetchListings()
        } catch {
            print("DEBUG: Could not fetch listings: \(error.localizedDescription)")
        }
    }
}
