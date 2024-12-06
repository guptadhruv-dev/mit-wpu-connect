//  CD_Achievements.swift
//  MIT Connect

//  Created by Dhruv Gupta on 05/11/22.

import SwiftUI

struct CD_Contact: View {
    @EnvironmentObject var viewModel: ViewModel
    let primary: Color?
    let secondary: Color?

    var body: some View {
        if let c = viewModel.selectedCommunity {
            VStack(alignment: .leading, spacing: 0) {
                // MARK: - Recruitment Content

                if c.recruitmentContent != nil {
                    Text(c.recruitmentContent!)
                        .multilineTextAlignment(.leading)
                        .padding(.top, 8)
                }

                // MARK: - Phone Section

                FramedTitle(title: "Phone", image: "phone.fill", primary: primary, secondary: secondary)
                    .padding(.top, 17)
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(c.phone, id: \.self) { phone in
                        Button {
                            let phoneNumberFormatted = "tel://" + phone.replacingOccurrences(of: " ", with: "")
                            guard let url = URL(string: phoneNumberFormatted) else { return }
                            UIApplication.shared.open(url)
                        } label: {
                            Text(phone)
                        }
                    }
                }
                .padding(.top, 17)

                // MARK: - Email Section

                FramedTitle(title: "Email", image: "envelope.fill", primary: primary, secondary: secondary)
                    .padding(.top, 17)
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(c.email, id: \.self) { email in
                        Button {
                            let emailFormatted = "mailto:" + email.replacingOccurrences(of: " ", with: "")
                            guard let url = URL(string: emailFormatted) else { return }
                            UIApplication.shared.open(url)
                        } label: {
                            Text(email)
                        }
                    }
                }
                .padding(.top, 17)

                // MARK: - Social Handles

                FramedTitle(title: "Connections", image: "person.crop.rectangle.stack.fill", primary: primary, secondary: secondary)
                    .padding(.vertical, 17)
                HStack(spacing: 17) {
                    if c.insta != nil {
                        Link(destination: URL(string: c.insta!)!) {
                            Image("insta")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    if c.facebook != nil {
                        Link(destination: URL(string: c.facebook!)!) {
                            Image("fb")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    if c.twitter != nil {
                        Link(destination: URL(string: c.twitter!)!) {
                            Image("twit")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    if c.linkedin != nil {
                        Link(destination: URL(string: c.linkedin!)!) {
                            Image("linkedin")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    if c.discord != nil {
                        Link(destination: URL(string: c.discord!)!) {
                            Image("discord")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    if c.website != nil {
                        Link(destination: URL(string: c.website!)!) {
                            Image("web")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                        }
                    }

                    Spacer()
                }
                .padding(.bottom, 17)

                // MARK: - Recruitment Button

                if c.recruitmentLink != nil {
                    HStack {
                        Spacer()
                        Link(destination: URL(string: c.recruitmentLink!) ?? URL(string: "https://dumacollective.com/404")!) {
                            Text(c.recruitmentButtonText ?? "Join Us")
                                .font(Font.custom("Ubuntu-Bold", size: 17))
                                .padding(.vertical, 10)
                                .padding(.horizontal, 8)
                        }
                        Spacer()
                    }
                    .foregroundColor(secondary == nil ? Color("Overlay") : secondary)
                    .background(primary == nil ? Color("Font") : primary)
                    .cornerRadius(5)
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
                }
            }
            .foregroundColor(primary == nil ? Color("Font") : primary)
            .font(Font.custom("Ubuntu-Light", size: 14))
            .padding(.bottom, 300)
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
