//
//  AccountView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-03-04.
//
import SwiftUI

struct AccountView : View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var isSignUp: Bool = false
    @State private var userLoggedIn: Bool = false
    
    var body: some View {
        ZStack {
            
            
            VStack(spacing: 20) {
                Text(isSignUp ? "Create an Account" : "Welcome to Expense Tracker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding(.bottom, 10)
                    .multilineTextAlignment(.center)
                
                // Username Field
                TextField("Username", text: $username)
                    .padding()
                    .frame(maxWidth: 300)
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(10)
                    .shadow(radius: 4)
                
                // Password Field
                SecureField("Password", text: $password)
                    .padding()
                    .frame(maxWidth: 300)
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(10)
                    .shadow(radius: 4)
                
                // Login / Sign Up Button
                Button(action: {
                    userLoggedIn.toggle()
                }) {
                    Text(isSignUp ? "Sign Up" : "Login")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: 200)
                        .background(Color.blue)
                        .cornerRadius(10)
                        .shadow(radius: 4)
                }
                .padding(.top, 10)
                
                // Toggle between Login & Sign Up
                Button(action: {
                    isSignUp.toggle()
                }) {
                    Text(isSignUp ? "Already have an account? Login" : "Don't have an account? Sign Up")
                        .font(.subheadline)
                        .foregroundColor(.black.opacity(0.8))
                        .underline()
                }
                .padding(.top, 5)
            }
            .padding()
        }
    }
}


#Preview {
    AccountView()
}
