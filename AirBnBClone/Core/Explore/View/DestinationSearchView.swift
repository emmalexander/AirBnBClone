//
//  DestinationSearchView.swift
//  AirBnBClone
//
//  Created by Ohiocheoya Emmanuel on 11/09/2025.
//

import SwiftUI

enum FilterOptions {
    case location
    case date
    case guest
}

struct DestinationSearchView: View {
    @Binding var show: Bool
    @State private var selectedOption = FilterOptions.location
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var numGuests = 0
    
    @ObservedObject var viewModel: ExploreViewModel
    
    var body: some View {
        VStack {
            HStack {
                Button(action: {
                    withAnimation(.snappy) {
                        viewModel.updateListings()
                        show.toggle()
                    }
                }) {
                    Image(systemName: "xmark.circle")
                        .imageScale(.large)
                        .foregroundStyle(.black)
                }
                
                Spacer()
                
                if !viewModel.searchLocation.isEmpty {
                    Button("Clear") {
                        viewModel.searchLocation = ""
                        viewModel.updateListings()
                    }
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                }
            }
            .padding()
            
            VStack (alignment: .leading){
                if selectedOption == .location {
                    Text("Where to?")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .imageScale(.small)
                        
                        TextField("Search destinations", text: $viewModel.searchLocation)
                            .font(.subheadline)
                            .onSubmit {
                                viewModel.updateListings()
                                show.toggle()
                            }
                    }
                    .frame(height: 44)
                    .padding(.horizontal)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(lineWidth: 1)
                            .foregroundStyle(Color(.systemGray4))
                    }
                } else {
                    CollapsedFilterView(title: "Where", subtitle: "Add destination")
                        .onTapGesture {
                            withAnimation(.snappy){ selectedOption = .location }
                        }
                }
            }
            .modifier(CollapsibleFilterViewModifier())
            .frame(height: selectedOption == .location ? 120 : 64)
            .onTapGesture {
                withAnimation(.snappy){ selectedOption = .location }
            }
            
            VStack(alignment: .leading) {
                if selectedOption == .date {
                    Text("When're you travelling?")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    VStack {
                        DatePicker("From", selection: $startDate, displayedComponents: .date)
                        
                        Divider()
                        
                        DatePicker("To", selection: $endDate, displayedComponents: .date)
                    }
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                    .fontWeight(.semibold)
                    
                } else {
                    CollapsedFilterView(title: "When", subtitle: "Add dates")
                        .onTapGesture {
                            withAnimation(.snappy){ selectedOption = .date }
                        }
                }
            }
            .modifier(CollapsibleFilterViewModifier())
            .frame(height: selectedOption == .date ? 160 : 64)
            .onTapGesture {
                withAnimation(.snappy){ selectedOption = .date }
            }
            
            VStack(alignment: .leading) {
                if selectedOption == .guest {
                    Text("Who's coming?")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    VStack {
                        Stepper("\(numGuests) Adults") {
                            numGuests += 1
                        } onDecrement: {
                            guard numGuests > 0 else { return }
                            numGuests -= 1
                        }
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    }
                } else {
                    CollapsedFilterView(title: "Who", subtitle: "Add guests")
                        .onTapGesture {
                            withAnimation(.snappy){ selectedOption = .guest }
                        }
                }
            }
            .modifier(CollapsibleFilterViewModifier())
            .frame(height: selectedOption == .guest ? 120 : 64)
            .onTapGesture {
                withAnimation(.snappy){ selectedOption = .guest }
            }
            
            Spacer()
        }
    }
}

#Preview {
    DestinationSearchView(show: .constant(true), viewModel: ExploreViewModel(service: ExploreService()))
}

struct CollapsibleFilterViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(radius: 10)
            .padding()
            
    }
}

struct CollapsedFilterView: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack {
            HStack {
                Text(title)
                    .foregroundStyle(.gray)
                
                Spacer()
                
                Text(subtitle)
            }
            .fontWeight(.semibold)
            .font(.subheadline)
        }
//        .padding()
//        .background(.white)
//        .clipShape(RoundedRectangle(cornerRadius: 12))
//        .shadow(radius: 10)
//        .padding()
    }
}
