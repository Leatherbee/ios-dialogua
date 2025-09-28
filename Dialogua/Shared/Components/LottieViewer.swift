////
////  LottieViewer.swift
////  Dialogua
////
////  Created by Filza Rizki Ramadhan on 23/09/25.
////
//
//import SwiftUI
//import Lottie
//
//struct LottieView: UIViewRepresentable {
//    let name: String
//    var loopMode: LottieLoopMode = .loop
//    var animationSpeed: CGFloat = 1.0
//
//    func makeUIView(context: Context) -> some UIView {
//        let view = UIView(frame: .zero)
//
//        let animationView = LottieAnimationView(name: name)
//        animationView.loopMode = loopMode
//        animationView.animationSpeed = animationSpeed
//        animationView.contentMode = .scaleAspectFit
//        animationView.play()
//
//        animationView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(animationView)
//
//        NSLayoutConstraint.activate([
//            animationView.topAnchor.constraint(equalTo: view.topAnchor),
//            animationView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            animationView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            animationView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//        ])
//
//        return view
//    }
//
//    func updateUIView(_ uiView: UIViewType, context: Context) {}
//}
import SwiftUI
import Lottie

struct LottieAnimationUIView: UIViewRepresentable {
    let animationName: String
    let width: CGFloat
    let height: CGFloat
    
    func makeUIView(context: Context) -> UIView {
        let containerView = UIView()
        
        let animationView = LottieAnimationView(name: animationName)
        animationView.loopMode = .loop
        animationView.contentMode = .scaleAspectFit // atau .scaleAspectFill
        animationView.translatesAutoresizingMaskIntoConstraints = false
        
        containerView.addSubview(animationView)
        
        // Set constraints
        NSLayoutConstraint.activate([
            animationView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            animationView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            animationView.topAnchor.constraint(equalTo: containerView.topAnchor),
            animationView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            animationView.widthAnchor.constraint(equalToConstant: width),
            animationView.heightAnchor.constraint(equalToConstant: height)
        ])
        
        animationView.play()
        
        return containerView
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
}
