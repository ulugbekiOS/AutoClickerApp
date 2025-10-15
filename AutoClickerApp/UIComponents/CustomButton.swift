//
//  CustomButton.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 16/10/25.
//

import SwiftUI

struct CustomButton: View {
    
    let action: () -> Void
    let icon: Bool
    let text: String
    let thinMaterial: Bool
    
    var body: some View {
        Button {
            action()
        } label: {
            ZStack{
                if thinMaterial{
                    Capsule()
                        .fill(.thinMaterial)
                }
                else{
                    Capsule()
                        .fill(.customButton)
                }
                HStack{
                    if icon{
                        Image(systemName: "plus")
                            .foregroundStyle(.white)
                            .font(.body)
                    }
                    Text(text)
                        .foregroundStyle(thinMaterial ? .black : .white)
                }
            }
            .frame(width: icon ? 191 : 128, height: icon ? 54 : 48)
        }
    }
}
