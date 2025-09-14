//
//  APIService.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
//

import Foundation

class APIService {
    func fetchAudioStream(from text: String) async throws -> AsyncThrowingStream<Data, Error> {
        guard let url = URL(string: "http://localhost:9000/api/v1/chat/stream") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "sessionId": randomString(length: 5),
            "scenario": "local-buddy",
            "message": "\(text)",
            "voice": "sage",
            "format": "mp3"
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (byteStream, response) = try await URLSession.shared.bytes(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return AsyncThrowingStream { continuation in
            Task {
                do {
                    var buffer = [UInt8]()
                    for try await byte in byteStream {
                        buffer.append(byte)
                        
                        if buffer.count >= 4096 {
                            continuation.yield(Data(buffer))
                            buffer.removeAll(keepingCapacity: true)
                        }
                    }
                    
                    if !buffer.isEmpty {
                        continuation.yield(Data(buffer))
                    }
                    
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: error)
                }
            }
        }
    }
    
    func randomString(length: Int) -> String {
      let letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
      return String((0..<length).map{ _ in letters.randomElement()! })
    }
}



