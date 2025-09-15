//
//  ExploreService.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 14/09/2025.
//

import Foundation

class ExploreService {
    func fetchListings() async throws -> [Listing]{
        return DeveloperPreview.shared.listing
    }
}

