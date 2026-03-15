//
//  FavouritesView.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import SwiftUI

struct FavouritesView: View {
    var dashboardViewModel: DashboardViewModel
    var favouritesViewModel: FavouritesViewModel
    
    var favoriteFilms: [Film] {
        let favouritesIDs = favouritesViewModel.savedFilmIDs
        
        switch dashboardViewModel.state {
        case .success(let films):
            return films.filter { favouritesIDs.contains($0.id) }
        default:
            return []
        }
    }
    
    var body: some View {
        NavigationStack {
            List(favoriteFilms) { film in
                NavigationLink(value: film) {
                    CustomFilmItemView(film: film)
                }
            }
            .navigationDestination(for: Film.self) { film in
                FilmDetailsView(film: film, favouritesViewModel: favouritesViewModel)
            }
        }
    }
}

#Preview {
    FavouritesView(dashboardViewModel: DashboardViewModel(networkService: MyNetworkService()),
                   favouritesViewModel: FavouritesViewModel(localDataStoreService: LocalDataStorageService()))
}
