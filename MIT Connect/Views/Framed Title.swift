//  Title.swift
//  MIT Connect

//  Created by Dhruv Gupta on 11/02/23.

import SwiftUI

struct FramedTitle: View {
    var title: String
    var image: String?
    var size: CGFloat?
    var font = 17.0
    var primary: Color?
    var secondary: Color?

    var body: some View {
        VStack(alignment: .leading, spacing: size != nil ? size! : 8) {
            Rectangle()
                .frame(height: 1)

            HStack(spacing: 2) {
                let arr = title.map { String($0) }
                if image != nil {
                    Image(systemName: image!)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 17)
                        .padding(.trailing, 8)
                }

                ForEach(0 ..< title.count, id: \.self) { char in
                    Text(arr[char])
                }

                Spacer()
            }

            Rectangle()
                .frame(height: 1)
        }
        .font(Font.custom("Ubuntu-Regular", size: font))
        .foregroundColor(primary == nil ? Color("Font") : primary)
    }
}

struct FramedTitle_Previews: PreviewProvider {
    static var previews: some View {
        FramedTitle(title: "About Us")
    }
}
