//  Cards.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import SwiftUI

struct Cards: View {
    var imageName: String
    var title: String
    var height: Int
    var width: Int?

    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: Double(height))
                .clipped()

            Text(title)
                .foregroundColor(Color("Font"))
                .font(Font.custom("Ubuntu-Bold", size: 24))
                .padding(.horizontal)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
        }
        .frame(width: Double(width ?? 300), alignment: .center)
        .padding(.bottom)
        .background(Rectangle()
            .foregroundColor(Color("Overlay"))
        )
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
        .padding()
    }
}
