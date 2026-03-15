//
//  CustomKeyValueView.swift
//  Movie_App
//
//  Created by user287788 on 3/8/26.
//

import SwiftUI

struct CustomKeyValueView: View {
    let key: String
    let value: String
    
    var body: some View {
        GridRow {
            Text(key)
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(width: 100, alignment: .leading)
            
            Text(value)
                .font(.subheadline)
        }
    }
}

#Preview {
    Grid(alignment: .leading) {
        CustomKeyValueView(key: "Director", value: "Some value")
    }
}
