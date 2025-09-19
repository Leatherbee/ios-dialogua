//
//  OnboardingView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//
import SwiftUI

struct OnboardingView: View {
    @State var vm = OnboardingViewModel()
    @EnvironmentObject private var router: NavigationRouter
    var body: some View {
        VStack {
            VStack{
                Text("Dialogua")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .foregroundColor(Color(red: 0.04, green: 0.24, blue: 0.25))
                Image("onboarding-image")
                    .resizable()
                    .frame(maxWidth: 178, maxHeight: 322)
                    .cornerRadius(24)
            
                
            }
            Spacer()
            VStack(spacing: 32){
                VStack(spacing: 4){
                    Text("Welcome to Dialogua")
                        .foregroundColor(Color.black)
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                    Text("Speak Indonesia Confidently")
                        .foregroundColor(Color.black)
                        .font(.body)
                }
                VStack(spacing: 10) {
                    Button("Get Started") {
                        vm.goToRegister(router: router)
                    }
                    .padding(.vertical, 18)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.white))
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.04, green: 0.24, blue: 0.25))
                    .cornerRadius(16)
                    Button("I already have an account") {
                        vm.goToLogin(router: router)
                    }
                    .padding(.vertical, 18)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.black))
                    .frame(maxWidth: .infinity)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .inset(by: 0.5)
                            .stroke(Color(.grey200), lineWidth: 1)
                    }                    .background(.white)
                    .cornerRadius(16)
                }
               
            }
            .padding(.vertical, 32)
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .background(.white)
            .clipShape(
                .rect(
                    topLeadingRadius: 32,
                    topTrailingRadius: 32
                )
            )
            
        }
        .padding(.top, 64)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .background(Color(red: 0.88, green: 0.91, blue: 0.89))
        
    }
}

#Preview {
    OnboardingView()
}

//Color(red: 0.88, green: 0.91, blue: 0.89)
//ZStack{
//    VStack {
//        Text("Dialogua")
//            .font(.largeTitle)
//            .fontWeight(.bold)
//            .frame(maxWidth: .infinity, alignment: .center)
//        Spacer()
//        Image("onboarding-image")
//
//    }
//    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
//}.frame(maxWidth: .infinity, maxHeight: .infinity)
