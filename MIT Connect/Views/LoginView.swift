//  LoginView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 18/02/23.

import SwiftUI

struct LoginView: View {
    @State var email = ""
    @State var password = ""
    @Binding var isLoginFormShowing: Bool
    @EnvironmentObject var model: ViewModel

    var body: some View {
        VStack(alignment: .leading) {
            Button {
                isLoginFormShowing = false
            } label: {
                Image(systemName: "chevron.backward.circle.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32)
                    .foregroundColor(Color("Navigation Bar"))
                    .padding(.horizontal)
            }

            Spacer()
            HStack {
                Spacer()
                Text("A U T H E N T I C A T I O N")
                    .font(Font.custom("Ubuntu-Regular", size: 20))
                    .foregroundColor(Color("Navigation Bar"))
                Spacer()
            }
            .padding(.bottom, 20)

            VStack {
                HStack {
                    TextField("Email", text: $email)
                    Button {
                        email = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(20)
                .background(Color("Background"))
                .cornerRadius(10)

                SecureField("Password", text: $password)
                    .padding(20)
                    .background(Color("Background"))
                    .cornerRadius(10)
            }
            .padding(.horizontal, 17)

            Spacer()

            VStack(spacing: 10) {
                Button {
                    model.login(email: email, password: password)
                } label: {
                    HStack {
                        Spacer()
                        Text("Login")
                            .padding()
                        Spacer()
                    }
                    .foregroundColor(Color("Background"))
                    .font(Font.custom("Ubuntu-Bold", size: 18))
                    .background(Color("Font"))
                    .cornerRadius(10)
                }

                Link(destination: URL(string: "https://forms.gle/KCfyqoVdz8hTG5nk6")!) {
                    HStack {
                        Spacer()
                        Text("Not Verified? Get Verified")
                            .padding()
                        Spacer()
                    }
                    .background(Color("Navigation Bar"))
                    .cornerRadius(10)
                    .foregroundColor(Color("Overlay"))
                    .font(Font.custom("Ubuntu-Bold", size: 18))
                    .frame(alignment: .center)
                }
            }
            .padding(.horizontal, 17)
        }
        .font(Font.custom("Ubuntu-Regular", size: 18))
        .background(Color("Overlay"))
    }
}

struct LP: PreviewProvider {
    static var previews: some View {
        LoginView(isLoginFormShowing: .constant(true))
    }
}
