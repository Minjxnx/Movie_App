//
//  LoadingState.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import Foundation

enum LoadingState<T: Equatable>: Equatable {
    case idle
    case loading
    case success(T)
    case failure(String)
    
    var isLoading: Bool {
        if case .loading = self {
            return true
        } else {
            return false
        }
    }
    
    var data: T? {
        if case .success(let value) = self {
            return value
        } else {
            return nil
        }
    }
    
    var error: String? {
        if case .failure(let message) = self {
            return message
        } else {
            return nil
        }
    }
}
