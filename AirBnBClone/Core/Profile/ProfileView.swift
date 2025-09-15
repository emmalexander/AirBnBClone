//
//  ProfileView.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 11/09/2025.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 32) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Profile")
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    
                    Text("Log in to start planning your next trip")
                        .font(.subheadline)
                    
                }
                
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

                HStack {
                    Text("Don't have an account?")
                    
                    Text("Sign up")
                        .underline()
                        .fontWeight(.semibold)
                }
                .font(.caption)
            }
            
            VStack(spacing: 24) {
                ProfileOptionRowView(title: "Settings", imageName: "gear")
                
                ProfileOptionRowView(title: "Accessibility", imageName: "gear")
                
                ProfileOptionRowView(title: "Visit the Help Center", imageName: "questionmark.circle")
            }
            .padding(.vertical)
        }
        .padding()
    }
}

#Preview {
    ProfileView()
}
