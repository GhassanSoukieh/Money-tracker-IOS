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
        
        
        NavigationStack {
            
            
            NavigationLink(
                destination: OverView(),
                isActive: Binding(
                    get: { viewModel.userLoggedIn },
                    set: { viewModel.userLoggedIn = $0 }
                )
            ) {
                EmptyView()
            }
            
            
            if (UserManager.shared.user.isLoggedIn == false){
                
                
                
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
                            if (viewModel.username.isEmpty || viewModel.password.isEmpty){
                                viewModel.inputIsEmpty = true
                            }
                            else{
                                viewModel.authenticate()
                            }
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
                        .alert(isPresented: $viewModel.inputIsEmpty) {  // Use .alert() modifier properly
                            Alert(title: Text("Error"), message: Text("Please fill all the fields"), dismissButton: .default(Text("OK")))
                        }
                        
                        
                        Button(action: {
                            viewModel.toggleAuthMode()
                        }) {
                            Text(viewModel.isSignUp ? "Already have an account? Login" : "Don't have an account? Sign Up")
                                .font(.subheadline)
                                .foregroundColor(.black.opacity(0.8))
                                .underline()
                        }
                        .padding(.top, 5)
                        
                        VStack
                        {
                            NavigationLink(destination: OverView()) {
                                Text ("Skip")
                            }
                            
                        }
                        
                        .padding()
                        .alert("Account not found", isPresented: $viewModel.userNotFound) {
                            Button("Got it") {
                                viewModel.userNotFound.toggle()
                            }
                        } message: {
                            Text("Make sure your username and password are correct")
                        }
                        .navigationBarBackButtonHidden(true)
                        
                        
                    }
                }
            }else{
                // The interfce when the user is logged in :
                VStack {
                    Spacer()
                    Text("Hey \(User.currentUser().userName ?? "no name")")
                    Text("You are Logged in")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Button(action: {
                        viewModel.logout()
                    }) {
                        Text("Sign out")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: 200)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .shadow(radius: 4)
                    }
                    
                    Spacer()
                    
                    NavBar()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .navigationBarBackButtonHidden(true)
            }// end of the view of the user logged in
            
            
        }
        
        
    }
}


#Preview {
    
    AccountView()
    
}
