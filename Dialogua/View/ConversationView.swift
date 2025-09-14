////
////  ConversationView.swift
////  Dialogua
////
////  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
////
//
//import SwiftUI
//
//struct ConversationView: View {
//    @StateObject private var viewModel = ConversationViewModel()
//
//    var body: some View {
//        VStack(spacing: 24) {
//            
//            // MARK: - Hasil Transkripsi dari STT
//            VStack(alignment: .leading, spacing: 8) {
//                Text("Recognized Speech")
//                    .font(.headline)
//                
//                if viewModel.userText.isEmpty {
//                    Text("No speech recognized yet")
//                        .foregroundColor(.secondary)
//                        .italic()
//                } else {
//                    Text(viewModel.userText)
//                        .padding(10)
//                        .background(Color.gray.opacity(0.2))
//                        .cornerRadius(8)
//                }
//            }
//            .frame(maxWidth: .infinity, alignment: .leading)
//            .padding(.horizontal)
//
//            // MARK: - Tombol Rekam
//            Button(action: {
//                if viewModel.isRecording {
//                    // Stop recording dan kirim ke backend
//                    Task {
//                        await viewModel.stopRecordingAndSend()
//                    }
//                } else {
//                    try? viewModel.startRecording()
//                }
//            }) {
//                HStack {
//                    Image(systemName: viewModel.isRecording ? "stop.circle.fill" : "mic.fill")
//                    Text(viewModel.isRecording ? "Stop Recording" : "Start Recording")
//                        .fontWeight(.semibold)
//                }
//                .frame(maxWidth: .infinity)
//                .padding()
//                .background(viewModel.isRecording ? Color.red.opacity(0.8) : Color.blue)
//                .foregroundColor(.white)
//                .cornerRadius(12)
//            }
//            .padding(.horizontal)
//
//            // MARK: - Status Loading / Streaming
//            if viewModel.isStreaming {
//                ProgressView("Processing audio response...")
//                    .padding()
//            }
//
//            // MARK: - Tombol Play Ulang Audio
//            if viewModel.hasAudio {
//                Button(action: {
//                    viewModel.playAudioAgain()
//                }) {
//                    HStack {
//                        Image(systemName: "play.circle.fill")
//                        Text("Play Response Again")
//                            .fontWeight(.semibold)
//                    }
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.green.opacity(0.8))
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//                }
//                .padding(.horizontal)
//            }
//
//            Spacer()
//        }
//        .padding(.top, 20)
//        .navigationTitle("Conversations")
//        .navigationBarTitleDisplayMode(.inline)
//    }
//}
