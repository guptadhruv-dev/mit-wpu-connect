//  Courses.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import SwiftUI

struct Courses: View {
    @EnvironmentObject var model: ViewModel
    @State var animationControl = 20.0
    @Binding var isCoursesShowing: Bool

    var body: some View {
        ScrollView(showsIndicators: false) {
            ZStack(alignment: .top) {
                VStack(alignment: .center) {
                    Text("Courses")
                        .font(Font.custom("Aboreto-Regular", size: 40))
                        .padding(.bottom, -5)
                    Rectangle()
                        .frame(width: animationControl, height: 1)

                    HStack(spacing: 0) {
                        Text("Offerred by ")
                            .font(Font.custom("Ubuntu-Light", size: 20))
                        Text("MIT ")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                        Text("WPU")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                    }
                }
                .padding(8)
                Button {
                    isCoursesShowing = false
                } label: {
                    HStack {
                        Image(systemName: "chevron.backward.circle.fill")
                            .resizable()
                            .foregroundColor(Color("Font"))
                            .frame(width: 35, height: 35)
                            .padding(.top, 40)
                            .padding(.leading, 30)
                        Spacer()
                    }
                }
            }

            if let courses = model.courses {
                VStack(alignment: .center, spacing: 24) {
                    ForEach(courses) { course in
                        VStack(spacing: 17) {
                            if course.links.count != course.schools.count {
                                Text("error")
                            }
                            Group {
                                Image(course.name)
                                    .resizable()
                                    .scaledToFit()
                                Text(course.name)
                                    .font(Font.custom("Ubuntu-Bold", size: 24))
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 17)
                                Rectangle()
                                    .frame(height: 1)
                                    .padding(.horizontal, 17)
                            }

                            ForEach(0 ..< course.schools.count) { index in
                                Button {
                                    let url = URL(string: course.links[index])!
                                    UIApplication.shared.open(url)
                                } label: {
                                    HStack {
                                        Text(course.schools[index])
                                            .multilineTextAlignment(.leading)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                    }
                                    .padding(.horizontal, 17)
                                }
                            }
                        }
                        .padding(.bottom, 17)
                        .font(Font.custom("Ubuntu-Regular", size: 16))
                        .foregroundColor(Color("Font"))
                        .background(
                            Color("Overlay")
                                .ignoresSafeArea())
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 17)
                .padding(.vertical)
            } else {
                ZStack {
                    Rectangle()
                        .foregroundColor(Color("Overlay"))
                    ProgressView()
                        .tint(Color("Font"))
                }.ignoresSafeArea()
            }
        }
        .foregroundColor(Color("Font"))
        .background(
            Color("Background")
                .ignoresSafeArea())
        .onAppear {
            model.decodeCoursesJSON()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    animationControl = 200
                }
            }
        }
    }
}

struct Courses_Previews: PreviewProvider {
    static var previews: some View {
        Courses(isCoursesShowing: .constant(true))
    }
}
