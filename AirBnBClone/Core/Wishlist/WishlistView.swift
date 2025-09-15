//
//  WishlistView.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 11/09/2025.
//

import SwiftUI

struct WishlistView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Log in to view your wishlists")
                            .font(.headline)
                        
                        Text("You can create, view or edit your wishlists once you've logged in.")
                            .font(.footnote)
                    }
                    
                    VStack {
                        Button {
                            print("Log in")
                        } label: {
                            Text("Log in")
                                .font(.headline)
                                .frame(width: 360, height: 48)
                                .foregroundStyle(.white)
                                .font(.headline)
                                .background(.pink)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Wishlists")
        }
    }
}

#Preview {
    WishlistView()
}
