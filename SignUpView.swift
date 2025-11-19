import SwiftUI
import FirebaseAuth

struct SignUpView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = "" 
    
    var body: some View {
        ZStack {
            LinearGradient.bookSmartBackground
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                Image("booksmart-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 120)
                    .padding(.bottom, 40)

                Spacer()
                
                VStack(spacing: 20) {
                    Group {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Username:")
                                .foregroundColor(.white.opacity(0.9))
                                .font(.system(size: 14))
                            TextField("Enter username", text: $username)
                                .autocapitalization(.none)
                                .padding()
                                .background(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.6)))
                                .foregroundColor(.white)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Email:")
                                .foregroundColor(.white.opacity(0.9))
                                .font(.system(size: 14))
                            TextField("Enter email", text: $email)
                                .autocapitalization(.none)
                                .keyboardType(.emailAddress)
                                .padding()
                                .background(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.6)))
                                .foregroundColor(.white)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Password:")
                                .foregroundColor(.white.opacity(0.9))
                                .font(.system(size: 14))
                            SecureField("Enter password", text: $password)
                                .autocapitalization(.none)
                                .padding()
                                .background(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.6)))
                                .foregroundColor(.white)
                        }
                    }
                    
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.system(size: 13))
                    }
                    
                    PrimaryButton(title: "Sign Up") {
                        registerUser()
                    }
                    
                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.white)
                        Button("Sign In") {
                            currentScreen = .signIn
                        }
                        .foregroundColor(Color(red: 120/255, green: 140/255, blue: 255/255))
                        .fontWeight(.medium)
                    }
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.05))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 24)
                
                Spacer()
            }
            .padding()
        }
    }
    
    // MARK: - Firebase Sign Up
    private func registerUser() {
            guard !username.isEmpty, !email.isEmpty, !password.isEmpty else {
                errorMessage = "Please fill in all fields."
                return
            }
            
            Auth.auth().createUser(withEmail: email, password: password) { result, error in
                if let error = error {
                    errorMessage = error.localizedDescription
                    print("Failed to create account: \(error.localizedDescription)")
                } else if let firebaseUser = result?.user {
                    print("Successfully created user: \(firebaseUser.email ?? "")")
                    
                    let changeRequest = firebaseUser.createProfileChangeRequest()
                    changeRequest.displayName = username
                    changeRequest.commitChanges { err in
                        if let err = err {
                            print("Failed to set username: \(err.localizedDescription)")
                        } else {
                            print("Username set successfully")
                            
                            // Update UserModel with current credentials
                            user.email = firebaseUser.email ?? ""
                            user.username = username
                        }
                    }
                    
                    currentScreen = .home
                }
            }
        }
    }
