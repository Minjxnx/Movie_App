//
//  AlamofireNetworkService.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import Alamofire

@MainActor
class AlamofireNetworkService: NetworkService {
    func fetch<T: Decodable>(url: String, type: T.Type) async throws -> T {
        do {
            try? await Task.sleep(nanoseconds: 1000_000_000)
            return try await AF.request(url).serializingDecodable(T.self).value
        } catch let error as AFError {
            if error.isInvalidURLError {
                throw APIError.invalidURL
            } else if error.isResponseSerializationError {
                throw APIError.decoding
            } else {
                throw APIError.networkError
            }
        } catch {
            throw APIError.networkError
        }
    }
}
