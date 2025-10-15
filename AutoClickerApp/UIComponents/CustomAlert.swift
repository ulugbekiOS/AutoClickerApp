//
//  CustomAlert.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 16/10/25.
//

import SwiftUI

struct CustomAlert: View {
    
    @Binding var url: String
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search something...", text: $url)
                    .textFieldStyle(.plain)
            }
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
            .padding()
        }
    }
}
