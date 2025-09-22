//
//  Roleplay.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 22/09/25.
//

import SwiftUI

struct RoleplayModalComponent: View {
    var onDismiss: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.85, green: 0.9, blue: 0.85))
                    .frame(width: 255, height: 146)
                
                Image("roleplay-start-icon")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 191, height: 191)
                    .foregroundColor(Color(red: 0.05, green: 0.31, blue: 0.31))
                    .offset(y: 14)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.top, 20)
            }
            .frame(width: 255, height: 146)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Text("Improve your pronunciation")
                .font(.body)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text("Practice by speaking in the provided scenario and repeat the words displayed on your screen.")
                .font(.caption)
                .fontWeight(.regular)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 16)
            
            Button {
                onDismiss()
            } label: {
                Text("Got it")
                    .font(.body)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .background(Color(red: 0.05, green: 0.31, blue: 0.31))
            .cornerRadius(16)
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .frame(width: 300)
        .background(Color.white)
        .cornerRadius(20)
    }
}

extension View {
    func pronunciationAlert(isPresented: Binding<Bool>, onDismiss: @escaping () -> Void) -> some View {
        self.alert("", isPresented: isPresented) {
            Button("OK") {
                onDismiss()
            }
        }
    }
    
    func pronunciationSheet(isPresented: Binding<Bool>, onDismiss: @escaping () -> Void) -> some View {
        self.sheet(isPresented: isPresented) {
            RoleplayModalComponent(onDismiss: onDismiss)
                .presentationDetents([.height(400)])
        }
    }
}

#Preview {
    RoleplayModalComponent(onDismiss: {
        print("Hai")
    })
}
