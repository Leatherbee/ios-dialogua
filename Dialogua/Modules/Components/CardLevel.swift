//
//  CardLevel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//

import SwiftUI

struct CardLevel: View {
    @State var progress: String
    @State var level: Int
    private var img: String {
        switch progress {
        case "Done":
            return "circle-succes"
        case "Progress":
            return "circle-progress"
        default:
            return "circle-locked"
        }
    }
    var body: some View {
        ZStack {
            Image(img)
                .resizable()
                .frame(width: 87, height: 87)
            Image("level\(level)")
                .resizable()
                .frame(width: 33.25, height: 32.25)
        }.frame(width: 87, height: 87)
    }
}

#Preview {
    CardLevel(progress: "Done", level: 1)
}
