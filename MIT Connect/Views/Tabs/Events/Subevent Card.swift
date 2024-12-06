//  Subevent Card.swift
//  MIT Connect

//  Created by Dhruv Gupta on 18/02/23.

import SwiftUI

struct Subevent_Card: View {
    let s: Subevent
    @EnvironmentObject var model: ViewModel
    let primary: Color?
    let secondary: Color?

    var body: some View {
        HStack(spacing: 8) {
            AsyncImage(url: URL(string: s.image ?? "")) { phase in
                switch phase {
                case let .success(image):

                    // Show the loaded image.
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 100)
                        .clipped()
                        .padding(.leading, 8)
                default:
                    Image("Placeholder")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 100, height: 100)
                        .clipped()
                        .padding(.leading, 8)
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(s.title)
                    .font(Font.custom("Ubuntu-Bold", size: 18))
                    .multilineTextAlignment(.leading)
                    .padding(.top, 4)
                    .lineLimit(nil)
                Text(s.subtitle)
                    .multilineTextAlignment(.leading)
                    .lineLimit(nil)

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        HStack(alignment: .center, spacing: 4) {
                            Image(systemName: "calendar")
                                .resizable()
                                .frame(width: 9, height: 9)

                            Text(s.date.formatted(date: .abbreviated, time: .omitted))
                                .lineLimit(1)
                                .fixedSize()
                        }
                        HStack(alignment: .bottom, spacing: 4) {
                            Image(systemName: "clock.fill")
                                .resizable()
                                .frame(width: 9, height: 9)

                            Text(s.date.formatted(date: .omitted, time: .shortened))
                                .lineLimit(1)

                            Spacer()
                        }
                    }

                    if let l = s.registrationLink {
                        Link(destination: URL(string: l) ?? URL(string: "https://dumacollective.com/404")!) {
                            Text("Register Now")
                                .padding(8)
                                .foregroundColor(secondary == nil ? Color("Overlay") : secondary)
                                .background(primary == nil ? Color("Font") : primary)
                                .cornerRadius(5)
                                .font(Font.custom("Ubuntu-Bold", size: 10))
                        }
                    }
                }
                .padding(.bottom, 4)
            }
            .font(Font.custom("Ubuntu-Light", size: 10))
            .padding(4)
        }
        .padding(.trailing, 8)
        .foregroundColor(primary == nil ? Color("Font") : primary)
        .background(secondary == nil ? Color("Overlay") : secondary)
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
    }
}
