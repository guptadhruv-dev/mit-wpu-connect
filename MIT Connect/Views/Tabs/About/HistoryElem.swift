//  HistoryElem.swift
//  MIT Connect

//  Created by Dhruv Gupta on 13/11/22.

import SwiftUI

struct HistoryElem: View {
    var year: String
    var content: [String]
    var height: Double

    var body: some View {
        HStack(spacing: 0) {
            Text(year)
                .font(Font.custom("Ubuntu-Bold", size: 45))
                .rotationEffect(Angle(degrees: 270))
                .padding(.horizontal, -16)
            VStack(spacing: 0) {
                Circle()
                    .frame(width: 25)
                Rectangle()
                    .frame(width: 5)
                Circle()
                    .frame(width: 25)
            }
            .padding(.trailing, 20)

            VStack(alignment: .leading) {
                ForEach(content, id: \.self) { con in
                    Spacer()
                    Text(con)
                        .font(Font.custom("Ubuntu-Bold", size: 16))
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
            }
            .padding(.vertical)
            Spacer()
        }
        .frame(height: height)
    }
}
