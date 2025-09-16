////
////  HomeListView.swift
////  Dialogua
////
////  Created by Filza Rizki Ramadhan on 11/09/25.
////
//
//import SwiftUI
//
//struct HomeListView: View {
//    @State private var imageHeight: CGFloat = 0
//
//    var body: some View {
//        ZStack(alignment: .top) {
//            VStack(){
//                Image("road")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(minWidth: 361, minHeight: 658)
//                    .background(
//                        GeometryReader { geo in
//                            Color.clear
//                                .onAppear {
//                                    imageHeight = geo.size.height
//                                }
//                        }
//                    )
//                
//            }.paddingVerticalResponsive(iPhone: 0, iPad: 18)
//            VStack(spacing:imageHeight / CGFloat(geoDivide())) {
//                HStack {
//                    CardLevel(progress: "Done", level: 1)
//                    Spacer()
//                    CardLevel(progress: "Done", level: 1)
//                }
//                .padding(.horizontal, 58)
//                HStack {
//                    CardLevel(progress: "Progress", level: 1)
//                }
//                .padding(.horizontal, 58)
//                HStack {
//                    CardLevel(progress: "Locked", level: 1)
//                    Spacer()
//                    CardLevel(progress: "Locked", level: 1)
//                }
//                .padding(.horizontal, 58)
//                HStack {
//                    CardLevel(progress: "Locked", level: 1)
//                }
//            }.paddingHorizontalResponsive(iPhone: 0, iPad: 64)
//            
//            VStack(spacing: imageHeight / 2 - CGFloat(spacingProgress())) {
//                VStack(spacing: 4){
//                    Image("plane")
//                        .resizable()
//                        .frame(width: 45, height: 47)
//                    HStack(spacing: 4){
//                        Image("crown-gold")
//                            .resizable()
//                            .frame(width: 17.5, height: 13.5)
//                        Image("crown-gold")
//                            .resizable()
//                            .frame(width: 24, height: 18)
//                        Image("crown-gray")
//                            .resizable()
//                            .frame(width: 17.5, height: 13.5)
//                    }
//                }
//                VStack(spacing: 4){
//                    Image("plane")
//                        .resizable()
//                        .frame(width: 45, height: 47)
//                    HStack(spacing: 4){
//                        Image("crown-gold")
//                            .resizable()
//                            .frame(width: 17.5, height: 13.5)
//                        Image("crown-gold")
//                            .resizable()
//                            .frame(width: 24, height: 18)
//                        Image("crown-gray")
//                            .resizable()
//                            .frame(width: 17.5, height: 13.5)
//                    }
//                }
//            }.padding(.top, 68)
//        }
//
//    }
//}
//
//
//#Preview {
//    HomeListView()
//}
//
//extension View{
//    func spacingProgress() -> Double {
//        let spacing = UIDevice.current.userInterfaceIdiom == .pad ? -50 : 54
//        return Double(spacing)
//    }
//}
