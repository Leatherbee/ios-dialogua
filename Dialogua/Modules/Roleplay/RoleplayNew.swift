//
//  RoleplayNew.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 22/09/25.
//

import SwiftUI
import AVKit
//"https://res.cloudinary.com/dbl8jroju/video/upload/v1758392705/level2_quiz1a_viqnab.mp4"
struct RoleplayNew: View {
    let player: AVPlayer?
    let message: String
    let isUserTurn: Bool
    @Binding var isRecording: Bool
    var onRecord: () -> Void
    var onStopRecord: () -> Void
    
    var body: some View {
        ZStack {
            VStack{
                if let player = player {
                    VideoPlayerFill(player: player)
                        .scaledToFill()
                        .ignoresSafeArea()
                        .frame(width: UIScreen.main.bounds.width,
                               height: UIScreen.main.bounds.height * 0.75)
                        .clipped()
                    
                        .onAppear { player.play() }
                        .onDisappear { player.pause() }
                } else {
                    Rectangle()
                        .fill(Color.black.opacity(0.3))
                        .frame(
                            width: UIScreen.main.bounds.width,
                        )
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .ignoresSafeArea()
                .background(Color.primary500)
            
            
            VStack {
                Spacer()
                VStack(spacing: 40) {
                    Text("Try saying the sentence below!")
                        .font(.system(size: 15, weight: .bold))
                    
                    Text(message)
                        .font(.system(size: 15, weight: .semibold))
                        .padding()
                        .background(Color.secondary500)
                        .cornerRadius(16)
                    
                    if isUserTurn {
                        VStack {
                            Button(action: {
                                if isRecording {
                                    onStopRecord()
                                } else {
                                    onRecord()
                                }
                            }) {
                                Image(systemName: "microphone")
                                    .font(.system(size: 34))
                                    .foregroundColor(.white)
                                    .frame(width: 87, height: 87)
                                    .background(isRecording ? Color.primary500 : Color.grey200)
                                    .clipShape(Circle())
                                    .shadow(radius: 5)
                            }
                            
                            Text(isRecording ? "Release to stop!" : "Hold to speak!")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                    }
                }
                .padding(.horizontal, 32)
                .padding(.vertical)
                .frame(maxWidth: .infinity, maxHeight: 350)
                .background(Color.white)
                .clipShape(
                    .rect(
                        topLeadingRadius: 32,
                        topTrailingRadius: 32
                    )
                )
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }.ignoresSafeArea()
    }
}

struct VideoPlayerFill: UIViewControllerRepresentable {
    let player: AVPlayer
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = player
        controller.showsPlaybackControls = false
        controller.videoGravity = .resizeAspectFill // 🔑 bikin fill
        return controller
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        uiViewController.player = player
    }
}

#Preview {
    //    RoleplayNew()
}
