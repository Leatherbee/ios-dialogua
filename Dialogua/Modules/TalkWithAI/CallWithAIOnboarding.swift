//
//  CallWithAi.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//
import SwiftUI

struct CallWithAIOnboardingView: View {
    @StateObject private var vm = CallWithAiViewModel()
    @EnvironmentObject private var router: NavigationRouter
    var body: some View {
        VStack(spacing:82){
            Image("call-with-ai")
                .resizable()
                .frame(width: 250, height: 200)
            VStack(spacing:46){
                VStack(spacing:8){
                    Text("Call with AI")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Lorem ipsum dolor sit amet amaterasu ala ala")
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        .frame(maxWidth: .infinity)
                        .font(.callout)
                }
                Button{
                    vm.startCall(router: router)
                } label: {
                    Text("Start Call")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color.white)
                        .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color.primary500)
                .frame(maxWidth: 215)
                .cornerRadius(16)
            }.frame(maxWidth: 270)
                
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
        .navigationTitle("Call with AI")
    }
}

#Preview {
    CallWithAIOnboardingView()
}
