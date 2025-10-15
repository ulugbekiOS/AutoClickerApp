//
//  MainView.swift
//  AutoClickerApp
//
//  Created by Ulugbek Ilhomov on 15/10/25.
//

import SwiftUI

struct MainView: View {
    
    let mockData: [String] = [
        "groupMe", "instagram", "justW", "kik",
        "likee", "linkedIn", "minecraft", "reddit",
        "roblox", "tikTok", "twitch", "whatsApp", "youTube"
    ]
    
    let columns: [GridItem] = [
        GridItem(), GridItem(), GridItem(), GridItem()
    ]
    
    @State var text: String = ""
    @State var url: String = ""
    @State private var addWeb = false
    
    var body: some View {
        NavigationStack{
            VStack{
                CustomToolBar({})
                CustomSearchBar(text: $text)
                LazyVGrid(columns: columns) {
                    ForEach(mockData, id: \.self) { item in
                        AppIcon(image: Image(item), action: {})
                    }
                }
                .padding()
                Text("Long press to edit")
                    .foregroundStyle(.iconBackground.opacity(0.25))
                    .font(.system(size: 14))
                CustomButton(action: {
                    addWeb.toggle()
                }, icon: true, text: "Add a web adress", thinMaterial: false)
                Spacer()
                    .toolbar(removing: .title)
            }
        }
        .alert("Add a website", isPresented: $addWeb) {
        } message: {
            CustomAlert(url: $url)
        }
    }
}

#Preview {
    MainView()
}
