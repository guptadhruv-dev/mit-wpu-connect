//  History.swift
//  MIT Connect

//  Created by Dhruv Gupta on 13/11/22.

import SwiftUI

struct History: View {
    @Binding var isHistoryShowing: Bool
    @State var animationControl = 20.0
    @State var animationControl2 = 200.0

    var body: some View {
        VStack {
            ZStack(alignment: .top) {
                VStack(alignment: .center) {
                    Text("History")
                        .font(Font.custom("Aboreto-Regular", size: 40))
                        .padding(.bottom, -5)
                    Rectangle()
                        .frame(width: animationControl, height: 1)

                    HStack(spacing: 0) {
                        Text("Of ")
                            .font(Font.custom("Ubuntu-Light", size: 20))
                        Text("MIT ")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                        Text("WPU")
                            .font(Font.custom("Ubuntu-Bold", size: 20))
                    }
                }
                .padding(8)

                Button {
                    isHistoryShowing = false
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

            ScrollView(showsIndicators: false) {
                VStack(spacing: -24) {
                    Group {
                        HistoryElem(year: "1981", content: ["A Newspaper Article featuring a story on the absence of Engineering Colleges in Maharashtra- India, leading to the failure of deserving candidates in securing admissions to Engineering colleges."], height: 240)
                        HistoryElem(year: "1983", content: ["5th August 1983. The first bell, which rang at 7.00 in the morning, was a moment to rejoice in the realization of a dream and the start of the MAEER Journey.", "On 24th June 1983, news announcements of the 1st Engineering College in Maharashtra offered a ray of hope to many engineering aspirants."], height: 300)
                        HistoryElem(year: "1987", content: ["Another chapter in the History of MAEER’s MIT began in 1987, with the establishment of both, the MIT School of Management and MIT School of Business (MITSOB) in the year of '87."], height: 240)
                        HistoryElem(year: "1995", content: ["MAEER’s MIT Polytechnic, Formerly known as Sri Savitribai Phule Women’s Polytechnic, Pune was finally established in the year of 1995."], height: 200)
                    }

                    HistoryElem(year: "1997", content: ["MAEER’s Maharashtra Institute of Pharmacy was established in the year of 199; and is now considered a part of the MIT World peace University."], height: 200)

                    HistoryElem(year: "2001", content: ["Established in 2001, MITCOE is a sister concern of MIT, Pune, and has been the destination of choice for most aspiring engineers. MIT-COE is now MIT-WPU."], height: 200)
                    HistoryElem(year: "2004", content: ["MAEER’s Arts, Commerce & Science College, Pune was a constituent unit of MAEER’s MIT Group established in 2004.", "MIT School of Management for Undergraduate Studies was established in 2004."], height: 220)
                    HistoryElem(year: "2005", content: ["MIT-SOG or the School of Government a part of MIT-WPU, is the first institute of its kind in India and the Asia, was established in 2005."], height: 200)
                    HistoryElem(year: "2017", content: ["MIT Pune is now MIT-World Peace University. MIT-WPU is among the best private universities in India offering courses in Engineering, Management, Governance, Law, Economics, Liberal Arts, Science, and Journalism."], height: 210)
                }
                .padding(.top, animationControl2)
            }
            .opacity(0.78)
        }
        .foregroundColor(Color("Font"))
        .background(ZStack {
            Color("Background")
            Image("History - Background")
                .resizable()
                .scaledToFill()
                .opacity(0.2)
        }
        .ignoresSafeArea())
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 1.2)) {
                    animationControl = 170
                    animationControl2 = 0
                }
            }
        }
    }
}

struct History_Previews: PreviewProvider {
    static var previews: some View {
        History(isHistoryShowing: .constant(true))
    }
}
