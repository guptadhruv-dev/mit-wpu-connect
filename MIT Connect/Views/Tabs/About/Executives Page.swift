//  Founders_Page.swift
//  MIT Connect

//  Created by Dhruv Gupta on 08/11/22.

import SwiftUI

struct Executives_Page: View {
    @State var animationControl = 20.0
    @State var animationControl2 = 0.0
    @Binding var isExecutivesShowing: Bool
    @State var selected = 0

    var body: some View {
        VStack {
            ZStack(alignment: .top) {
                VStack(alignment: .center) {
                    Text("Executives")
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
                    isExecutivesShowing = false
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
                VStack(alignment: .leading) {
                    HStack(alignment: .center, spacing: 0) {
                        Spacer()
                        HStack(alignment: .center) {
                            Spacer()
                            Button {
                                withAnimation(.easeInOut) {
                                    selected = 0
                                }

                            } label: {
                                Text("THE FOUNDER")
                                    .font(Font.custom("Ubuntu-Bold", size: 14))
                                    .padding()
                                    .foregroundColor(selected == 0 ? Color("Overlay") : Color("Font"))
                                    .frame(width: 120)
                                    .multilineTextAlignment(.center)
                            }
                            Spacer()
                        }
                        .background(selected == 0 ? Color("Font") : Color("Overlay"))
                        .cornerRadius(10, corners: [.topLeft, .bottomLeft])

                        HStack(alignment: .center) {
                            Spacer()

                            Button {
                                withAnimation(.easeInOut) {
                                    selected = 1
                                }

                            } label: {
                                Text("THE PRESIDENT")
                                    .multilineTextAlignment(.center)
                                    .font(Font.custom("Ubuntu-Bold", size: 14))
                                    .padding()
                                    .foregroundColor(selected == 1 ? Color("Overlay") : Color("Font"))
                                    .frame(width: 120)
                            }
                            Spacer()
                        }
                        .background(selected == 1 ? Color("Font") : Color("Overlay"))
                        .cornerRadius(10, corners: [.topRight, .bottomRight])
                        Spacer()
                    }
                    .padding(.horizontal)

                    Image(selected == 0 ? "Dr. Vishwanath Karad" : "Mr. Rahul Karad")
                        .resizable()
                        .saturation(animationControl2)
                        .scaledToFit()
                        .cornerRadius(10)
                        .padding()

                    VStack(alignment: .leading) {
                        Text(selected == 0 ? "Rev. Prof. Dr. Vishwanath D. Karad" : "Mr. Rahul Vishwanath Karad")
                            .font(Font.custom("Ubuntu-Bold", size: 28))
                            .padding(.trailing, 50)
                        Rectangle()
                            .frame(height: 1)
                            .padding(.vertical, 5)
                        Text(selected == 0 ? "Founder and President" : "Executive President")
                            .font(Font.custom("Ubuntu-Regular", size: 20))
                        Text("MIT World Peace University")
                            .font(Font.custom("Ubuntu-Light", size: 22))

                        VStack(alignment: .leading, spacing: 20) {
                            Image(systemName: "quote.opening")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 30)

                            if selected == 1 {
                                Text("Greetings!")
                                    .font(Font.custom("Ubuntu-LightItalic", size: 18))
                            }
                            Text(selected == 0 ? "I have always been trying to understand from the bottom of my heart to find the answer, whether it was my own Capabilities, dedication, determination and a tremendous sense of commitment or was it my fate or destiny that also helped me in all my endeavors, which made it possible for MIT to happen. I have still not found the correct answer, but I sincerely feel that both these factors have played equal roles in my mission." : "I am delighted to welcome the aspiring students of Higher Education on a vibrant journey of learning at MIT-World Peace University (MIT-WPU), which is the Flagship University of MIT Group of Institutions. You will surely attach a sense of pride with this very precincts that boasts of its legacy of four decades which has produced many brilliant and gifted minds over the years. We have always been uniquely committed to providing the young minds not just the necessary means and knowledge to excel in their professional lives, but also teaching the values that are vital to mould them as complete human beings. Over 1, 00, 000 proud Alumni, doing extraordinary assignments around India and the globe, are testimony to our commitment and high standard of teachings.")
                                .font(Font.custom("Ubuntu-LightItalic", size: 18))

                            if selected == 1 {
                                Group {
                                    Text("Today the world has been shaped by advances in Science & Technology. The knowledge and information is available at an unthinkable pace and students of today may be engaged in future, in kinds of jobs that perhaps are not even thinkable today. They need to learn critical skills and transferable competencies in order to face the unforeseen challenges of professional life. They have to be trained to possess a universal mindset to enable them to interact in the melting pot of the globalized world. It will require plenty of creative and innovative teaching for building such strong contents in their character. Being one of the top colleges in the fields of Engineering, Management, Arts, Science & Commerce over the years we have always thought ahead of time and hence, have risen to meet such challenges by adopting transformational changes in the way we impart education to you at MIT-WPU.")

                                    Text("Having the status of a ‘State University’ now, we have the freedom and autonomy available to us to incorporate the very best for imparting world class education for our students. While we will be following UGC guidelines, but have set ‘Technology, Research, Social Innovation and Partnerships’ as university’s’ core approach. With the synergy of academia with technology, technology with research, research with industry, industry with economy, economy with social innovation and social innovation with peace, we are committed to make MIT-WPU a world class space of intellectual excellence, where reason and rationality reigns, humanism rules, and learning becomes a great adventure.")
                                    Text("With this vision, the peace component in the curriculum and yoga practices have been quite thoughtfully added to the credit system. Our prominent National Initiatives- Bhartiya Chhatra Sansad, National Teachers Congress, Rashtriya Sarpanch Sansad, and National Women’s Parliament involving active student participation aids in sensitising them towards their role in nation building efforts.")

                                    Text("We value the faith bestowed in us by students and parents over the years, which empowers us to deliver on Continuously Updated Education across disciplines. I invite you to join hands with us to synergize our efforts for developing the young minds as global citizens by keeping the development of our society and nation at the core of their hearts.")

                                    VStack(alignment: .leading, spacing: 0) {
                                        Text("With Best Wishes,")
                                        Text("Rahul V. Karad")
                                    }
                                }
                                .font(Font.custom("Ubuntu-LightItalic", size: 18))
                            }

                            Rectangle()
                                .frame(height: 1)
                                .padding(.vertical, 5)

                            Text(selected == 0 ? "An eminent educationist having a teaching experience of more than 40 years in College of Engineering as an Undergraduate and Postgraduate Professor, is a man of great vision who is totally committed to the development of technical education and the cause of raising the qualities of life for the Indian masses. He was awarded the Doctorate in Philosophy and Education by the International University of Washington." : "Rahul Vishwanath Karad is an enterprising educationist at the forefront of the 72 institute, 55000 student strong MAEER’S MIT Group of Institutions, Pune. He is the Executive President of MIT-WPU.")
                            Text(selected == 0 ? "He is the founder of various initiatives such as World Paece Dome, Maharashtra Institute of Technology, WORLD PEACE CENTER of MAEER’s MIT, Pune, UNESCO CHAIR for Human Rights, Democracy and Peace, MIT World Peace University Shree Kshetra Alandi Parisar Vikas Samiti, Saint Shree Dnyaneshwara and Saint Shree Tukaram Endowment Lecture Series Trust." : "A graduate in engineering, a post graduate in management from Cardiff U.K, and an alumnus of the Harvard Business School, USA, Rahul is committed to channelizing the power of youth to augment the country of India, by ensuring their true potential is realised by providing them with a holistic and value based education.")

                            Text(selected == 0 ? "Furthermore, Rev. Prof. Dr. V D Karad has been honored by the various awards such as National award for the year 1992 for the most outstanding work in Engineering and Technical Education for his commendable rural development work in the field of Environmental and Pollution Control at Shree Kshetra Alandi-Dehu, “Madhav – Mandakini Award” for his commendable work in the field of Rural Development – Environmental and Pollution Control at Shree Kshetra Alandi – Dehu in Pune district for changing the outlook of these holy places. He has been a member of various organizations of national international repute." : "This commitment of his has resulted in the founding of the MIT School of Government, the first institute of its kind in Asia which is committed to strengthening the fabric of Indian Democratic Leadership. His underlying belief in the democratic process and his faith in the youth of the country has led him to found the leading Indian platform for students interested in politics and development of the country, the “INDIAN STUDENT PARLIAMENT” (BHARATIYA CHHATRA SANSAD). A roaring success, every year 10 to 12,000 politically and socially active students from about 450 universities across 29 states of India, participate in the annual conclave.")

                            if selected == 1 {
                                Text("Understanding that no culture or civilization can prosper without the active participation of women as equals in the legislative and corporate spheres, Rahul is the Founder & Convener of National Women’s Parliament (NWP), a common platform for women from diverse background like politics, industry, the arts and judiciary. Over 18,000 women from colleges of Higher Education were connected to women legislatures, parliamentarians, corporate leaders, and representatives from social sector.")
                                Text("To further this cause of nation building he has created the National Teachers’ Congress (NTC), a platform for teachers of Higher Education (undergraduate and post-graduate colleges) from across the nation. He is also the Founder of Rashtriya Sarpanch Sansad, a unique initiative to bring together Sarpanchs from different villages, Government, Media and Experts with a long-term Vision of Rural Development.")
                            }

                            HStack {
                                Spacer()
                                Link(destination: selected == 0 ? URL(string: "http://www.vishwanathkarad.com/")! : URL(string: "http://rahulkarad.com/")!) {
                                    Text("More Information")
                                        .font(Font.custom("Ubuntu-Bold", size: 15))
                                        .padding()
                                        .background(Rectangle()
                                            .foregroundColor(Color("Secondary"))
                                            .cornerRadius(10).shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4))
                                        .padding(.top, 5)
                                        .padding(.bottom, 100)
                                }
                                Spacer()
                            }
                        }
                        .font(Font.custom("Ubuntu-Light", size: 16))
                        .padding(.top)
                    }
                    .font(Font.custom("Ubuntu-Light", size: 18))
                    .padding(.horizontal)
                }
                .padding(17)
            }
        }
        .foregroundColor(Color("Font"))
        .background(Color("Background"))
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    animationControl = 230
                    animationControl2 = 1
                }
            }
        }
    }
}

struct Executives_Page_Previews: PreviewProvider {
    static var previews: some View {
        Executives_Page(isExecutivesShowing: .constant(true))
    }
}
