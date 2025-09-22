//
//  apiConfig.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//
import Alamofire
import Foundation
enum HTTPMethodType {
    case get, post, put, delete
    
    var afMethod: HTTPMethod {
        switch self {
        case .get: return .get
        case .post: return .post
        case .put: return .put
        case .delete: return .delete
        }
    }
}
class APIBuilder {
    private let config = AppConfig()
    private var path: String = ""
    private var method: HTTPMethodType = .get
    private var headers: HTTPHeaders = []
    private var parameters: Parameters = [:]
    private var encoding: ParameterEncoding = URLEncoding.default
    private var files: [(url: URL, name: String)] = []
    
    func setPath(_ path: String) -> APIBuilder {
        self.path = path
        return self
    }
    
    func setMethod(_ method: HTTPMethodType) -> APIBuilder {
        self.method = method
        return self
    }
    
    func addHeader(key: String, value: String) -> APIBuilder {
        headers.add(name: key, value: value)
        return self
    }
    
    func addParam(key: String, value: Any) -> APIBuilder {
        parameters[key] = value
        return self
    }
    
    func setJSONEncoding() -> APIBuilder {
        encoding = JSONEncoding.default
        return self
    }
    
    func addFile(path: String, name: String) -> APIBuilder {
        files.append((url: URL(fileURLWithPath: path), name: name))
        return self
    }
    
    private func buildURL() -> String {
        return config.apiURL.appendingPathComponent(path).absoluteString
    }
    
    func execute<T: Decodable>(_ type: T.Type, completion: @escaping (Result<T, AFError>) -> Void) {
        AF.request(buildURL(),
                   method: method.afMethod,
                   parameters: parameters,
                   encoding: encoding,
                   headers: headers)
        .validate()
        .responseDecodable(of: T.self) { response in
            completion(response.result)
        }
    }
    
    func executeMultipart<T: Decodable>(_ type: T.Type, completion: @escaping (Result<T, AFError>) -> Void) {
        AF.upload(multipartFormData: { multipart in
            for (key, value) in self.parameters {
                if let data = "\(value)".data(using: .utf8) {
                    multipart.append(data, withName: key)
                }
            }
            for file in self.files {
                multipart.append(file.url, withName: file.name)
            }
        }, to: buildURL(), method: method.afMethod, headers: headers)
        .validate()
        .responseDecodable(of: T.self) { response in
            completion(response.result)
        }
    }
    
    func executeData(completion: @escaping (Result<Data, AFError>) -> Void) {
        AF.request(buildURL(),
                   method: method.afMethod,
                   parameters: parameters,
                   encoding: encoding,
                   headers: headers)
        .validate()
        .responseData { response in
            completion(response.result)
        }
    }
}

