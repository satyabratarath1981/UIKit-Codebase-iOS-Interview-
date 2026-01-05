//
//  APIManager.swift
//  AlmofireSwift
//
//  Created by Satyabrata Rath on 08/12/24.
//

import Alamofire
import Foundation

struct APIResponse: Codable {
    let success: Bool?
    let message: String?
}

import Alamofire

class FileDownloader {
    func downloadFile(from url: String, to destinationPath: String, completion: @escaping (Result<URL, Error>) -> Void) {
        let destination: DownloadRequest.Destination = { _, _ in
            let fileURL = URL(fileURLWithPath: destinationPath)
            return (fileURL, [.removePreviousFile, .createIntermediateDirectories])
        }

        AF.download(url, to: destination)
            .validate() // Ensures valid HTTP response
            .response { response in
                switch response.result {
                case .success(let fileURL):
                    if let fileURL = fileURL {
                        print("File downloaded to: \(fileURL.path)")
                        completion(.success(fileURL))
                    } else {
                        completion(.failure(AFError.responseSerializationFailed(reason: .inputFileNil)))
                    }
                case .failure(let error):
                    print("Download failed: \(error)")
                    completion(.failure(error))
                }
            }
    }
}

class FileUploader {
    func uploadFile(filePath: String, to url: String, completion: @escaping (Result<APIResponse, Error>) -> Void) {
        let fileURL = URL(fileURLWithPath: filePath)
        
        AF.upload(fileURL, to: url)
            .validate() // Ensures the HTTP response is valid
            .responseDecodable(of: APIResponse.self) { response in
                switch response.result {
                case .success(let apiResponse):
                    print("Upload successful: \(String(describing: apiResponse.message))")
                    completion(.success(apiResponse))
                case .failure(let error):
                    print("Upload failed: \(error.localizedDescription)")
                    completion(.failure(error))
                }
            }
    }
}

class APIManager {
    static var shared = APIManager()
    private init() {}
    
    func fetchUsers(completion: @escaping (Result<[User], Error>) -> Void) {
        let url = "https://jsonplaceholder.typicode.com/users"
        AF.request(url, method: .get)
            .validate()
            .responseDecodable(of: [User].self) { response in
                switch response.result {
                case .success(let users):
                    completion(.success(users))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        
    }
    
    func createUser(user: User, completion: @escaping (Result<APIResponse, Error>) -> Void) {
        let url = "https://jsonplaceholder.typicode.com/users"
        let parameters: Parameters = [
            "name": user.name,
            "email": user.email
        ]
        
        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default)
            .validate(contentType: ["application/json", "text/html"])
            .responseDecodable(of: APIResponse.self) { response in
                switch response.result {
                case .success(let apiResponse):
                    completion(.success(apiResponse))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}

