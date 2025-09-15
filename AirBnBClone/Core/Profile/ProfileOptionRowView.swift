//
//  ProfileOptionRowView.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 11/09/2025.
//

import SwiftUI

struct ProfileOptionRowView: View {
    var title: String
    var imageName: String
    
    var body: some View {
        VStack {
            HStack {
                Image(systemName: imageName)
                
                Text(title)
                    
                Spacer()
                
                Image(systemName: "chevron.right")
            }
            
            Divider()
        }
    }
}

#Preview {
    ProfileOptionRowView(title: "Settings", imageName: "gear")
}
