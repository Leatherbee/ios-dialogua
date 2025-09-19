//
//  HomeSheet.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI

struct HomeSheet: View {
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text("Level 1")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
                Spacer()
                Text("Cancel")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
            }
            Text("Recognize and choose greetings that are appropriate to the time context.")
                .font(.body)
                .fontWeight(.regular)
                .frame(maxWidth: .infinity, alignment: .leading)
            Button {
                
            } label: {
                
            }

        }
    }
}

#Preview {
    HomeSheet()
}
