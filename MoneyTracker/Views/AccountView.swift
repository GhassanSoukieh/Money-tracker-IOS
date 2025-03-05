//
//  AccountView.swift
//  MoneyTracker
//
//  Created by Ghassan Soukieh on 2025-03-04.
//
import SwiftUI

struct AccountView: View {

    @State private var viewModel = AccountViewVM()
    
    var body: some View {
        if (viewModel.userLoggedIn == false){
            ZStack {
                VStack(spacing: 20) {
                    Text(viewModel.isSignUp ? "Create an Account" : "Welcome to Expense Tracker")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.bottom, 10)
                        .multilineTextAlignment(.center)
                    

                    TextField("Username", text: $viewModel.username)
                        .padding()
                        .frame(maxWidth: 300)
                        .background(Color.white.opacity(0.9))
                        .cornerRadius(10)
                        .shadow(radius: 4)
                    
                    // Password Field
                    SecureField("Password", text: $viewModel.password)
                        .padding()
                        .frame(maxWidth: 300)
                        .background(Color.white.opacity(0.9))
                        .cornerRadius(10)
                        .shadow(radius: 4)
                    

                    Button(action: {
                        viewModel.authenticate()
                    }) {
                        Text(viewModel.isSignUp ? "Sign Up" : "Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: 200)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .shadow(radius: 4)
                    }
                    .padding(.top, 10)
                    

                    Button(action: {
                        viewModel.toggleAuthMode()
                    }) {
                        Text(viewModel.isSignUp ? "Already have an account? Login" : "Don't have an account? Sign Up")
                            .font(.subheadline)
                            .foregroundColor(.black.opacity(0.8))
                            .underline()
                    }
                    .padding(.top, 5)
                }
                .padding()
                .alert("Account not found", isPresented: $viewModel.userNotFound) {
                    Button("Got it") {
                        viewModel.userNotFound.toggle()
                    }
                } message: {
                    Text("There is no such user in our database")
                }
            }
        }else{
            Text("User Logged in")
        }
        
        
    }
}


#Preview {
    AccountView()
}
