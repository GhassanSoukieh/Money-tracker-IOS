//
//  Lobby.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-06.
//

import SwiftUI

struct Lobby: View {
    @State var viewModel = LobbyVM()
    @Binding var done: Bool
    var body: some View {
        VStack{
            ForEach(viewModel.users, id: \.self.id) { user in
                HStack{
                    Text(user.name)
                    Spacer()
                    Text(viewModel.hasInvitations(user: user) ?"Invitation sent"  : "Invite")
                        .padding(.horizontal , 30)
                        .padding(.vertical , 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .onTapGesture {
                            if !viewModel.hasInvitations(user: user){
                                viewModel.sendInvite(user: user)
                            }
                        }
                }
            }
            HStack{
                Spacer()
                Text("Done")
                    .padding(.horizontal , 30)
                    .padding(.vertical , 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .onTapGesture {
                        print(done)
                        done.toggle()
                    }
            }
        }
        
    }
}

#Preview {
    //Lobby()
}
