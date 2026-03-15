//
//  CustomFilmItemView.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import SwiftUI

struct CustomFilmItemView: View {
    let film: Film
    
    var body: some View {
        HStack {
            CustomImageView(url: URL(string: film.image))
                .frame(width: 100, height: 150)
            
            VStack(alignment: .leading) {
                Text(film.title)
                    .bold()
                
                Text("Directed by \(film.director)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text("Released on \(film.releaseDate)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    CustomFilmItemView(film: .example)
}
