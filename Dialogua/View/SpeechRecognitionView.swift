////
////  SpeechRecognitionView.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//
//struct SpeechRecognitionView: View {
//    @StateObject private var speechRecognizer = SpeechRecognizer()
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 30) {
//                VStack(spacing: 10) {
//                    Circle()
//                        .fill(speechRecognizer.isRecording ? Color.red : Color.gray)
//                        .frame(width: 20, height: 20)
//                        .scaleEffect(speechRecognizer.isRecording ? 1.2 : 1.0)
//                        .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: speechRecognizer.isRecording)
//                    
//                    Text(speechRecognizer.isRecording ? "Listening..." : "Ready to listen")
//                        .font(.headline)
//                        .foregroundColor(speechRecognizer.isRecording ? .red : .primary)
//                }
//                
//                ScrollView {
//                    Text(speechRecognizer.transcript.isEmpty ? "Tap the microphone to start recording" : speechRecognizer.transcript)
//                        .padding()
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .background(Color.gray.opacity(0.1))
//                        .cornerRadius(12)
//                        .font(.body)
//                }
//                .frame(minHeight: 200)
//                
//                HStack(spacing: 40) {
//                    Button(action: {
//                        if speechRecognizer.isRecording {
//                            speechRecognizer.stopRecording()
//                        } else {
//                            speechRecognizer.startRecording()
//                        }
//                    }) {
//                        Image(systemName: speechRecognizer.isRecording ? "stop.circle.fill" : "mic.circle.fill")
//                            .font(.system(size: 60))
//                            .foregroundColor(speechRecognizer.isRecording ? .red : .blue)
//                    }
//                    .disabled(!speechRecognizer.isAvailable)
//                    
//                    Button(action: {
//                        speechRecognizer.clearTranscript()
//                    }) {
//                        Image(systemName: "trash.circle.fill")
//                            .font(.system(size: 40))
//                            .foregroundColor(.orange)
//                    }
//                    .disabled(speechRecognizer.transcript.isEmpty)
//                }
//                
//                if let errorMessage = speechRecognizer.errorMessage {
//                    Text(errorMessage)
//                        .foregroundColor(.red)
//                        .multilineTextAlignment(.center)
//                        .padding()
//                }
//                
//                Spacer()
//            }
//            .padding()
//            .navigationTitle("Speech Recognition")
//            .onAppear {
//                speechRecognizer.requestPermissions()
//            }
//        }
//    }
//}
