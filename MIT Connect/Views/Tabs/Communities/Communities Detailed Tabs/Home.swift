//  CD_Home.swift
//  MIT Connect

//  Created by Dhruv Gupta on 30/10/22.

import SwiftUI

struct CD_Home: View {
    @EnvironmentObject var viewModel: ViewModel
    @Environment(\.colorScheme) var colorScheme
    let primary: Color?
    let secondary: Color?

    var body: some View {
        if let c = viewModel.selectedCommunity {
            VStack(spacing: 0) {
                // MARK: - Brand Logo and Title

                VStack(alignment: .center, spacing: 1) {
                    if c.logo.count == 2 {
                        AsyncImage(url: colorScheme == .light ? URL(string: c.logo[0]) : URL(string: c.logo[1])) { phase in
                            switch phase {
                            case let .success(image):
                                // Show the loaded image.
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 120)
                                    .padding(.bottom, 17)
                                    .padding(.top, 8)
                                    .padding(.horizontal, 17)
                            default:
                                Image("Placeholder")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 120)
                                    .padding(.bottom, 17)
                                    .padding(.top, 8)
                                    .padding(.horizontal, 17)
                            }
                        }
                        .smoothAnimation()

                    } else {
                        AsyncImage(url: URL(string: c.logo[0])) { phase in
                            switch phase {
                            case let .success(image):
                                // Show the loaded image.
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 120)
                                    .padding(.bottom, 17)
                                    .padding(.top, 8)
                                    .padding(.horizontal, 17)
                            default:
                                Image("Placeholder")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 120)
                                    .padding(.bottom, 17)
                                    .padding(.top, 8)
                                    .padding(.horizontal, 17)
                            }
                        }
                        .smoothAnimation()
                    }

                    Text(c.name)
                        .font(Font.custom("Ubuntu-Bold", size: 30))
                        .multilineTextAlignment(.center)
                    Text(c.caption)
                        .multilineTextAlignment(.center)
                }

                // MARK: - Text Section

                FramedTitle(title: "About Us", image: "person.text.rectangle.fill", primary: primary, secondary: secondary)
                    .padding(.vertical, 17)

                Group {
                    ForEach(c.description, id: \.self) { description in

                        HStack {
                            Text(description)
                                .multilineTextAlignment(.leading)
                            Spacer()
                        }
                        .padding(.bottom, 17)
                    }
                }

                // MARK: - Executive Board

                if c.executives != nil {
                    FramedTitle(title: "Executive Board", image: "suitcase.fill", primary: primary, secondary: secondary)
                        .padding(.top, 17)
                    VStack(spacing: 17) {
                        ForEach(c.executives!, id: \.self) { executive in

                            // Profile
                            HStack(spacing: 10) {
                                AsyncImage(url: URL(string: executive.image ?? "")) { phase in
                                    switch phase {
                                    case let .success(image):
                                        // Show the loaded image.
                                        image
                                            .resizable()
                                            .frame(width: 60, height: 60)
                                            .cornerRadius(5)
                                            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                                    default:
                                        Image("User")
                                            .resizable()
                                            .frame(width: 60, height: 60)
                                            .cornerRadius(5)
                                            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                                    }
                                }
                                .smoothAnimation()

                                VStack(alignment: .leading, spacing: 1) {
                                    Spacer()
                                    Text(executive.name)
                                        .font(Font.custom("Ubuntu-Bold", size: 17))

                                    HStack {
                                        Spacer()
                                    }

                                    Text(executive.designation)
                                        .font(Font.custom("Ubuntu-Regular", size: 14))
                                        .opacity(0.8)

                                    Spacer()
                                }
                                .padding(.horizontal, 10)
                                .background(secondary == nil ? Color("Overlay") : secondary)
                                .cornerRadius(5)
                                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                            }
                        }
                    }
                    .padding(.vertical, 17)
                }
            }
            .smoothAnimation()
            .foregroundColor(primary == nil ? Color("Font") : primary)
            .padding(.bottom, 300)
            .font(Font.custom("Ubuntu-Light", size: 14))
            .padding(.horizontal, 17)
            .background(secondary == nil ? Color("Overlay") : secondary)

        } else {
            ZStack {
                Rectangle()
                    .foregroundColor(Color("Overlay"))
                ProgressView()
                    .tint(Color("Font"))
            }.ignoresSafeArea()
        }
    }
}
