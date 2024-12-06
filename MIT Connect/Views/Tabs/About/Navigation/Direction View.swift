//  DirectionView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 09/11/22.

import SwiftUI

struct DirectionView: View {
    var loc: Location

    var body: some View {
        VStack {
            HStack {
                Image("ATBG")
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 55, height: 55)
                VStack(alignment: .leading) {
                    Text(loc.locationName)
                        .font(Font.custom("Ubuntu-Bold", size: 18))
                    Text(loc.locationDesc)
                        .font(Font.custom("Ubuntu-Light", size: 18))
                }
                Spacer()
                Image(systemName: "arrowshape.turn.up.forward.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30)
            }
            .padding([.top, .horizontal])
            .foregroundColor(Color("Font"))
            LocDirectionsView(loc: loc)
        }
        .background(Color("Overlay"))
        .ignoresSafeArea()
    }
}
