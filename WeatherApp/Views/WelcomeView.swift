//
//  WelcomeView.swift
//  WeatherApp
//
//  Created by Ashu Sharma on 23/11/25.
//

import SwiftUI
import CoreLocationUI

struct WelcomeView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack {
            VStack(spacing: 20) {
                Text("Welcome to the weather app")
                    .bold()
                    .font(.title)
                Text("Please share your location to get weather in your area")
                    .padding()
            }
            .multilineTextAlignment(.center)
            .padding()
            
            LocationButton(.shareCurrentLocation) {
                locationManager.requestLocation()
            }
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .symbolVariant(.fill)
        }
        
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
            )
    }
}

#Preview {
    WelcomeView()
}
