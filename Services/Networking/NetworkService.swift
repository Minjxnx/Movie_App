//
//  NetworkService.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import Foundation

protocol NetworkService {
    func fetch<T: Decodable>(url: String, type: T.Type) async throws -> T
}
