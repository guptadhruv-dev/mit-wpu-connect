//  Announcement Preview.swift
//  MIT Connect

//  Created by Dhruv Gupta on 26/09/22.

import SwiftUI

struct Announcement_Preview: View {
    @EnvironmentObject var viewModel: ViewModel
    let announcement: Announcement

    var body: some View {
        // MARK: Image

        HStack(spacing: 13) {
            AsyncImage(url: URL(string: announcement.image ?? "")) { phase in
                switch phase {
                case let .success(image):

                    // Show the loaded image.
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 40, height: 40)
                default:
                    Image("announcement")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 40, height: 40)
                        .padding(5)
                        .foregroundColor(Color("Background"))
                        .background(Circle().foregroundColor(Color("Navigation Bar")))
                }
            }
            .smoothAnimation()

            // MARK: Text Section

            VStack(alignment: .leading, spacing: 2) {
                Text(announcement.title)
                    .font(Font.custom("Ubuntu-Bold", size: 16))
                    .multilineTextAlignment(.leading)
                Text(announcement.subtitle)
                    .font(Font.custom("Ubuntu-Light", size: 14))
                    .multilineTextAlignment(.leading)
            }

            Spacer()

            // MARK: Right Arrow

            Image(systemName: "greaterthan")
                .resizable()
                .opacity(0.8)
                .frame(width: 10, height: 16)
                .padding(.trailing)
        }
        .smoothAnimation()
        .padding(13)
        .background(Rectangle()
            .cornerRadius(10)
            .foregroundColor(Color("Overlay"))
            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4))
        .foregroundColor(Color("Font"))
        .padding(.bottom, 10)
    }
}
