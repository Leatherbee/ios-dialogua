//
//  TalkWithAIRepository.swift
//  Dialogua
//
//  Created by Assistant on 25/01/25.
//

import Foundation
import Alamofire

struct ChatToSpeechRequest: Codable {
    let message: String
}

class TalkWithAIRepository {
    func getChatToSpeech(message: String, completion: @escaping (Result<Data, AFError>) -> Void) {
        APIBuilder()
            .setPath("conversations/chat-to-speech")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "message", value: message)
            .executeData(completion: completion)
    }
}

