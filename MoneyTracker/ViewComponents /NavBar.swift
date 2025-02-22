//
//  NavBar.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-02-02.
//

import SwiftUI

struct NavBar: View {
    let budget : Budget
    let font = FontStyle()
    var body: some View {
        
        
        
        
        NavigationStack{
            
            Text("")
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    NavigationLink(destination: ExtraViews(budget : budget)) {
                        Image(systemName: "ellipsis.circle.fill" )
                            .font(.system(size: 24))
                            //.foregroundColor(.black)
                    }
                    Spacer()
                    NavigationLink(destination: OverView(budget : budget)) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 24))
                            //.foregroundColor(.black)
                    }
                    Spacer()
                    NavigationLink(destination: OverView(budget : budget)) {
                        Image(systemName: "person.circle")
                            .font(.system(size: 24))
                            //.foregroundColor(.black)
                    }
                }
            }
            .frame(height: 100)
        }
    }
}

#Preview {

}
