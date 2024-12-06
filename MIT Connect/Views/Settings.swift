//  Settings.swift
//  MIT Connect

//  Created by Dhruv Gupta on 09/11/22.

import SwiftUI

struct Settings: View {
    @Environment(\.safeAreaInsets) private var safeAreaInsets

    var body: some View {
        VStack(spacing: 17) {
            VStack(alignment: .leading) {
                Text("Settings")
                Rectangle()
                    .frame(height: 0.5)
            }.padding(.top, safeAreaInsets.top + 17)

            VStack(alignment: .leading, spacing: 12) {
                Link(destination: URL(string: "https://mitconnectpvp.blogspot.com/")!) {
                    HStack {
                        Text("Privacy Policy")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                }

                Link(destination: URL(string: "https://forms.gle/q7BS9Vt7ufMyJ55h7")!) {
                    HStack {
                        Text("Raise an Issue")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                }

                Link(destination: URL(string: "https://forms.gle/xZaqDpfX4MgrFLPa6")!) {
                    HStack {
                        Text("Suggest a Feature")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                }

                Link(destination: URL(string: "https://forms.gle/r3ZYwKFKuXoipUuYA")!) {
                    HStack {
                        Text("Edit Existing Data")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                }

                Spacer()
            }
            .font(Font.custom("Ubuntu-Light", size: 20))
        }
        .padding(.horizontal, 17)
        .font(Font.custom("Ubuntu-Bold", size: 32))
        .foregroundColor(Color("Font"))
        .background(Color("Background"))
        .ignoresSafeArea()
    }
}
