//
//  Lobby.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import SwiftUI

struct Lobby: View {
    @State var viewModel = LobbyVM()
    var body: some View {
        ForEach(viewModel.users, id: \.self.id) { user in
            HStack{
                Text(user.name)
                Spacer()
                
            }
        }
    }
}

#Preview {
    Lobby()
}
