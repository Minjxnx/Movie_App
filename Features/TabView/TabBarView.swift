//
//  TabBarView.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import SwiftUI

struct TabBarView: View {
    @State var dashboardViewModel = DashboardViewModel(networkService: AlamofireNetworkService())
    @State var favouritesViewModel = FavouritesViewModel(localDataStoreService: LocalDataStorageService())
    
    var body: some View {
        TabView {
            DashboardView(dashboardViewModel: dashboardViewModel,
                          favouritesViewModel: favouritesViewModel)
                .tabItem {
                    Label("Dashboard", systemImage: "house")
                }
            
            FavouritesView(dashboardViewModel: dashboardViewModel,
                           favouritesViewModel: favouritesViewModel)
                .tabItem {
                    Label("Favourites", systemImage: "heart")
                }
        }
    }
}

#Preview {
    TabBarView()
}
