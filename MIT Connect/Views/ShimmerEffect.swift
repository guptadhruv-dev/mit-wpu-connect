//  ShimmerEffect.swift
//  MIT Connect

//  Created by Dhruv Gupta on 05/03/23.

import SwiftUI

struct ShimmerEffectBox: View {
    private var gradientColors = [
        Color("Navigation Bar").opacity(0.1),
        Color("Navigation Bar").opacity(0.2),
        Color("Navigation Bar").opacity(0.1),
    ]
    @State var startPoint: UnitPoint = .init(x: -1.8, y: -1.2)
    @State var endPoint: UnitPoint = .init(x: 0, y: -0.2)
    var body: some View {
        LinearGradient(colors: gradientColors,
                       startPoint: startPoint,
                       endPoint: endPoint)
            .onAppear {
                withAnimation(.easeInOut(duration: 1)
                    .repeatForever(autoreverses: false))
                {
                    startPoint = .init(x: 1, y: 1)
                    endPoint = .init(x: 2.2, y: 2.2)
                }
            }
    }
}

struct ShimmerEffectBox_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 20) {
                ForEach(0 ... 5, id: \.self) { _ in

                    VStack(spacing: 17) {
                        ShimmerEffectBox()
                            .frame(height: 100)
                            .cornerRadius(10)

                        ShimmerEffectBox()
                            .frame(height: 200)
                            .cornerRadius(10)
                    }
                    .padding(17)
                    .background(Color("Navigation Bar").opacity(0.1))
                    .cornerRadius(10)
                }
                Spacer()
            }
            .padding(.horizontal, 17)
        }
        .ignoresSafeArea()
        .background(
            Color("Background"))
    }
}
