//  CD_Achievements.swift
//  MIT Connect

//  Created by Dhruv Gupta on 06/11/22.

import SwiftUI

struct CD_Achievements: View {
    @EnvironmentObject var viewModel: ViewModel
    let primary: Color?
    let secondary: Color?

    var body: some View {
        let c = viewModel.selectedCommunity!
        VStack(spacing: 0) {
            if c.achievements != nil {
                ForEach(c.achievements!, id: \.self) { achievement in

                    VStack(alignment: .leading, spacing: 17) {
                        AsyncImage(url: URL(string: achievement.image ?? "")) { phase in
                            switch phase {
                            case let .success(image):
                                // Show the loaded image.
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            default:
                                Image("Placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            }
                        }
                        .smoothAnimation()

                        Text(achievement.description)
                            .multilineTextAlignment(.leading)
                            .padding(.horizontal, 17)
                            .padding(.bottom, 17)
                    }
                    .smoothAnimation()
                    .background(secondary == nil ? Color("Overlay") : secondary)
                    .cornerRadius(10)
                    .padding(.bottom, 17)
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                }
            }
        }
        .foregroundColor(primary == nil ? Color("Font") : primary)
        .font(Font.custom("Ubuntu-Light", size: 16))
        .padding(.top, 17)
        .padding(.horizontal, 17)
    }
}
