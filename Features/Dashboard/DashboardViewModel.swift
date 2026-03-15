//
//  DashboardViewModel.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import Foundation
import Observation

@MainActor
@Observable
class DashboardViewModel {
    var networkService: NetworkService
    var state: LoadingState<[Film]> = .idle
    
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func fetchMovies() async {
        state = .loading
        
        do {
            let films = try await networkService.fetch(url: "https://ghibliapi.vercel.app/films", type: [Film].self)
            state = .success(films)
        } catch {
            state = .failure("Something went wrong")
        }
    }
}
