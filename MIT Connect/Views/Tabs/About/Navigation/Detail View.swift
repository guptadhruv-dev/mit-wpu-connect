//  DetailView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 14/11/22.

import SwiftUI

struct DetailView: View {
    var loc: Location
    @State private var showDirections = false
    @EnvironmentObject var model: ViewModel

    var body: some View {
        VStack(alignment: .leading) {
            GeometryReader { geom in

                // Image
                Image(uiImage: model.imageAssets[loc.locationImageURL] ?? UIImage(systemName: "building.2.crop.circle.fill")!)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geom.size.width, height: geom.size.height)
                    .clipped()
            }

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Spacer()
                    }

                    Text(loc.locationName)
                        .font(Font.custom("Ubuntu-Bold", size: 30))
                    Text(loc.locationDesc)
                        .font(Font.custom("Ubuntu-Light", size: 20))
                        .opacity(0.8)
                }
                .padding(.top, 8)

                // Divider
                Rectangle()
                    .frame(height: 0.7)
                    .cornerRadius(10)
                    .padding(.vertical, 10)

                HStack {
                    Text(loc.locationDetailedDesc)
                        .font(Font.custom("Ubuntu-Light", size: 15))
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
                .padding(.bottom, 20)
                Button {
                    showDirections = true
                } label: {
                    Text("Get Directions")
                        .font(Font.custom("Ubuntu-Bold", size: 15))
                        .padding()
                        .background(Rectangle()
                            .foregroundColor(Color("Overlay"))
                            .cornerRadius(10).shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4))
                        .padding(.bottom, 50)
                }
            }
            .padding(.horizontal, 17)
        }
        .ignoresSafeArea()
        .foregroundColor(Color("Font"))
        .background(Color("Background").opacity(0.9))
        .sheet(isPresented: $showDirections) {
            HalfSheet {
                LocDirectionsView(loc: loc)
                    .ignoresSafeArea()
            }
            .ignoresSafeArea()
        }
    }
}
