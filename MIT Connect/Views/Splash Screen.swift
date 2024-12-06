//  ContentView.swift
//  MIT Connect

//  Created by Dhruv Gupta on 15/09/22.

import SwiftUI

struct SplashScreen: View {
    @Binding var splashScreen: Bool
    @State var uni_name = false
    @State var uni_motto_opacity = 0.0
    @State var opacity_name = 0.0
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: -3) {
            Spacer()
            HStack {
                Spacer()
            }

            Image("Dome")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .brightness(colorScheme == .dark ? 0.2 : 0)

            if uni_name == true {
                Image("Name")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .brightness(colorScheme == .dark ? 0.2 : 0)
                    .opacity(opacity_name)

                Image("Motto")
                    .resizable()
                    .aspectRatio(contentMode: .fit)

                    .opacity(uni_motto_opacity)
                    .brightness(colorScheme == .dark ? 0.2 : 0)
            }

            Spacer()
        }
        .padding(.horizontal, 70)

        .background(colorScheme == .light ? .white : .black)
        .animation(.easeInOut(duration: 0.7), value: uni_name)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                uni_name = true
                withAnimation(.easeIn(duration: 0.8)) {
                    opacity_name = 1
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    withAnimation(.easeIn(duration: 0.3)) {
                        uni_motto_opacity = 1
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            withAnimation(.easeInOut) {
                                splashScreen = false
                            }
                        }
                    }
                }
            }
        }
    }
}

struct SplashScreen_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreen(splashScreen: .constant(true))
    }
}
