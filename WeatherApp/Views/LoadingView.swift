//
//  LoadingView.swift
//  WeatherApp
//
//  Created by Ashu Sharma on 23/11/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ProgressView()
            .progressViewStyle(CircularProgressViewStyle(
                tint: .white
            ))
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
    }
}

#Preview {
    LoadingView()
}
