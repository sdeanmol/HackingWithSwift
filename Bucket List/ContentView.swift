//
//  ContentView.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 10/05/26.
//

import LocalAuthentication
import MapKit
import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    @State private var isHybridMode = false

    var mapStyle: MapStyle {
        isHybridMode ? .hybrid : .standard
    }

    let startPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 56, longitude: -3),
            span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
        )
    )

    var body: some View {
        Group {
            if viewModel.isUnlocked {
                ZStack(alignment: .bottomTrailing) {
                    MapReader { proxy in
                        Map(initialPosition: startPosition) {
                            ForEach(viewModel.locations) { location in
                                Annotation(
                                    location.name,
                                    coordinate: location.coordinate
                                ) {
                                    Button {
                                        viewModel.selectedPlace = location
                                    } label: {
                                        Image(systemName: "star.circle")
                                            .resizable()
                                            .foregroundStyle(.red)
                                            .frame(width: 24, height: 24)
                                            .background(.white)
                                            .clipShape(.circle)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .mapStyle(mapStyle)
                        .sheet(item: $viewModel.selectedPlace) { place in
                            EditView(location: place) { newLocation in
                                viewModel.update(location: newLocation)
                            }
                        }
                        .onTapGesture { position in
                            if let coordinate = proxy.convert(
                                position,
                                from: .local
                            ) {
                                viewModel.addLocation(at: coordinate)
                            }
                        }
                    }
                    Button {
                        isHybridMode.toggle()
                    } label: {
                        Image(
                            systemName: isHybridMode ? "map" : "globe.americas.fill"
                        )
                        .padding()
                        .background(.ultraThinMaterial)
                        .clipShape(Circle())
                        .shadow(radius: 3)
                    }
                    .padding()

                }
            } else {
                Button("Unlock Places", action: viewModel.authenticate)
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(.capsule)
            }
        }
        .alert("Authentication Error", isPresented: $viewModel.showingAuthenticationError) {
            Button("OK") { }
        } message: {
            Text(viewModel.authenticationErrorMessage)
        }
    }
}

#Preview {
    ContentView()
}
