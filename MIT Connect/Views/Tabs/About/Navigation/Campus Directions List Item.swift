//  CampusDirectionListItem.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import SwiftUI

struct CampusDirectionListItem: View {
    var loc: Location
    @EnvironmentObject var model: ViewModel

    var body: some View {
        HStack {
            Image(uiImage: model.imageAssets[loc.locationImageURL] ?? UIImage(systemName: "building.2.crop.circle.fill")!)
                .resizable()
                .clipShape(Circle())
                .frame(width: 50, height: 50)
            VStack(alignment: .leading, spacing: 1) {
                HStack {
                    Text(loc.locationName)
                        .font(Font.custom("Ubuntu-Bold", size: 16))
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
                Text(loc.locationDesc)
                    .font(Font.custom("Ubuntu-Light", size: 12))
                    .multilineTextAlignment(.leading)
            }
            .padding(.leading, 5)
            Spacer()
            Image(systemName: "chevron.forward")
                .resizable()
                .scaledToFit()
                .frame(height: 15)
                .padding(.trailing, 8)
        }
        .padding(10)
        .background(Rectangle().foregroundColor(Color("Overlay")))
        .cornerRadius(10)
        .foregroundColor(Color("Font"))
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
        .padding(.horizontal, 17)
    }
}
