//
//  GeminiClient.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import Foundation
//import GoogleGenerativeAI

//final class GeminiClientService {
//    private let apiKey : String = "AIzaSyBUyWcdbXuNPWTFXYFXzNmIsdY3153VwxU"
//    private let model : GenerativeModel
//    
//    init() {
//        self.model = GenerativeModel(name: "gemini-1.5-flash", apiKey: apiKey)
//    }
//    
//    func sendRequest(prompt : String) async -> String {
//        let response = try? await model.generateContent(prompt)
//        if let resp = response {
//            return resp.text ?? "sorry, your response is not available"
//        } else {
//            print("Response : \(String(describing: response))")
//            return "Error, please check your internet"
//            
//        }
//    }
//}
//
//private extension String? {
//    var nonEmpty: String? {
//        guard let s = self, !s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
//        return s
//    }
//}
