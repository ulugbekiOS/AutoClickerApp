//
//  CustomToolBar.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 15/10/25.
//

import SwiftUI

//struct CustomToolBar: ToolbarContent {
//
//    let action: () -> Void
//
//    var body: some ToolbarContent {
//        ToolbarItem(placement: .) {
//            VStack(alignment: .leading){
//                Text("Auto Clicker")
//                    .font(.title)
//                    .fontWeight(.bold)
//                Text("Customize clicks to suit your needs")
//            }
//        }
//        ToolbarItem(placement: .topBarTrailing) {
//            Button {
//                action()
//            } label: {
//                Image.settingGear
//                    .font(.system(size: 24))
//            }
//        }
//    }
//}

struct CustomToolBar: View {
    
    let action: () -> Void
    
    init(_ settingAction: @escaping () -> Void) {
        self.action = settingAction
    }
    
    var body: some View {
        HStack{
            
            VStack(alignment: .leading){
                Text("Auto Clicker")
                    .font(.system(size: 30))
                    .fontWeight(.bold)
                Text("Customize clicks to suit your needs")
                    .foregroundStyle(.iconBackground.opacity(0.5))
                    .font(.callout)
                
            }
            Spacer()
            Button {
                action()
            } label: {
                Image.settingGear
                    .font(.system(size: 24))
            }
        }
        .padding()
    }
}
