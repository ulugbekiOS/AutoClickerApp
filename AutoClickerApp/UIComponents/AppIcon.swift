//
//  AppButtons.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 15/10/25.
//

import SwiftUI

struct AppIcon: View {
    
    let image: Image
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            ZStack{
                RoundedRectangle(cornerRadius: 28)
                    .foregroundStyle(.iconBackground.opacity(0.03))
                image
                    .resizable()
                    .frame(width: 50, height: 50)
            }
            .frame(width: 85, height: 84)
        }
    }
}
