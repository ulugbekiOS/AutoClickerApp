//
//  CustomSearchBar.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 16/10/25.
//

import SwiftUI

struct CustomSearchBar: View {
    
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.iconBackground.opacity(0.25))
            
            TextField("Enter a web address or search", text: $text)
                .foregroundColor(.iconBackground.opacity(0.25))
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 32)
                .fill(.iconBackground.opacity(0.03))
                .stroke(.iconBackground.opacity(0.1), lineWidth: 1)
        )
        .padding()
    }
}
