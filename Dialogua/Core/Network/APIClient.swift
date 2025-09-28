//
//  APIClient.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//
import Alamofire
import Foundation

final class APIClient {
    
    /**
     Normal Request
     */
    func execute<T: Decodable>(
        request: APIRequest,
        responseType: T.Type,
        completion: @escaping (Result<T, AFError>) -> Void
    ) {
        AF.request(
            request.url,
            method: request.method,
            parameters: request.parameters,
            encoding: request.encoding,
            headers: request.headers
        )
        .validate()
        .responseDecodable(of: T.self) { response in
            completion(response.result)
        }
    }
    
    /**
     Multipart Upload
     */
    func executeMultipart<T: Decodable>(
        request: APIRequest,
        responseType: T.Type,
        completion: @escaping (Result<T, AFError>) -> Void
    ) {
        AF.upload(multipartFormData: { multipart in
            for (key, value) in request.parameters {
                if let data = "\(value)".data(using: .utf8) {
                    multipart.append(data, withName: key)
                }
            }
            for file in request.files {
                multipart.append(file.url, withName: file.name)
            }
        }, to: request.url, method: request.method, headers: request.headers)
        .validate()
        .responseDecodable(of: T.self) { response in
            completion(response.result)
        }
    }
    
    /**
     Raw Data (Download, etc.)
     */
    func executeData(
        request: APIRequest,
        completion: @escaping (Result<Data, AFError>) -> Void
    ) {
        AF.request(
            request.url,
            method: request.method,
            parameters: request.parameters,
            encoding: request.encoding,
            headers: request.headers
        )
        .validate()
        .responseData { response in
            completion(response.result)
        }
    }
}

