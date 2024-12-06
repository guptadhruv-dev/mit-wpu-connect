//  Community_Card.swift
//  MIT Connect

//  Created by Dhruv Gupta on 26/10/22.

import SwiftUI

struct Community_Card: View {
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var viewModel: ViewModel
    var community: Community
    let primary: Color?
    let secondary: Color?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Spacer()
                if community.logo.count == 2 {
                    AsyncImage(url: colorScheme == .light ? URL(string: community.logo[0]) : URL(string: community.logo[1])) { phase in
                        switch phase {
                        case let .success(image):
                            // Show the loaded image.
                            image
                                .resizable()
                                .scaledToFit()
                                .clipped()
                                .frame(height: 100)
                                .padding(10)
                        default:
                            Image("Placeholder")
                                .resizable()
                                .scaledToFit()
                                .clipped()
                                .frame(height: 100)
                                .padding(10)
                        }
                    }
                    .smoothAnimation()

                } else {
                    AsyncImage(url: URL(string: community.logo[0])) { phase in
                        switch phase {
                        case let .success(image):
                            // Show the loaded image.
                            image
                                .resizable()
                                .scaledToFit()
                                .clipped()
                                .frame(height: 100)
                                .padding(10)
                        default:
                            Image("Placeholder")
                                .resizable()
                                .scaledToFit()
                                .clipped()
                                .frame(height: 100)
                                .padding(10)
                        }
                    }
                }

                Spacer()
            }
            .cornerRadius(10)

            VStack(alignment: .center, spacing: 2) {
                Text(community.name)
                    .font(Font.custom("Ubuntu-Bold", size: 30))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                HStack { Spacer() }
                Text(community.caption)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }

            Rectangle()
                .frame(height: 1)

            Text(community.shortDesc)
                .multilineTextAlignment(.leading)
        }
        .smoothAnimation()
        .padding(17)
        .foregroundColor(primary == nil ? Color("Font") : primary)
        .font(Font.custom("Ubuntu-Light", size: 14))
        .background(Rectangle()
            .foregroundColor(secondary == nil ? Color("Overlay") : secondary)
            .cornerRadius(10)
            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4))
    }
}
