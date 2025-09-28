import Alamofire
import Foundation

final class APIRequestBuilder {
    private let config = AppConfig()
    private var path: String = ""
    private var method: HTTPMethodType = .get
    private var headers: HTTPHeaders = []
    private var parameters: Parameters = [:]
    private var encoding: ParameterEncoding = URLEncoding.default
    private var files: [(url: URL, name: String)] = []
    
    func setPath(_ path: String) -> APIRequestBuilder {
        self.path = path
        return self
    }
    
    func setMethod(_ method: HTTPMethodType) -> APIRequestBuilder {
        self.method = method
        return self
    }
    
    func addHeader(key: String, value: String) -> APIRequestBuilder {
        headers.add(name: key, value: value)
        return self
    }
    
    func addParam(key: String, value: Any) -> APIRequestBuilder {
        parameters[key] = value
        return self
    }
    
    func setJSONEncoding() -> APIRequestBuilder {
        encoding = JSONEncoding.default
        return self
    }
    
    func addFile(path: String, name: String) -> APIRequestBuilder {
        files.append((url: URL(fileURLWithPath: path), name: name))
        return self
    }
    
    private func buildURL() -> String {
        return config.apiURL.appendingPathComponent(path).absoluteString
    }
    
    func build() -> APIRequest {
        return APIRequest(
            url: buildURL(),
            method: method.afMethod,
            headers: headers,
            parameters: parameters,
            encoding: encoding,
            files: files
        )
    }
}

struct APIRequest {
    let url: String
    let method: HTTPMethod
    let headers: HTTPHeaders
    let parameters: Parameters
    let encoding: ParameterEncoding
    let files: [(url: URL, name: String)]
}
