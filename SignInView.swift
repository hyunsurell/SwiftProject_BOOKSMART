import SwiftUI
import FirebaseAuth

struct SignInView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel
    @State private var email = ""
    @State private var password = ""
    @State private var rememberMe = false
    @State private var errorMessage = "" 
    
    var body: some View {
        ZStack {
            LinearGradient.bookSmartBackground.ignoresSafeArea()
            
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
                            Text("Email or Username:")
                                .foregroundColor(.white.opacity(0.9))
                                .font(.system(size: 14))
                            TextField("Enter email or username", text: $email)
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
                    
                    HStack {
                        Toggle("Remember me", isOn: $rememberMe)
                            .toggleStyle(CustomCheckboxToggleStyle())
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button("Forgot password?") {}
                            .foregroundColor(.white.opacity(0.8))
                            .font(.system(size: 13))
                    }
                    
                    // PrimaryButton triggers Firebase login
                    PrimaryButton(title: "Login") {
                        signInUser()
                    }
                    
                    HStack {
                        Text("Don’t have an account?")
                            .foregroundColor(.white)
                        Button("Sign Up") {
                            currentScreen = .signUp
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
    
    // MARK: - Firebase Sign In
    private func signInUser() {
            guard !email.isEmpty, !password.isEmpty else {
                errorMessage = "Please enter both email and password."
                return
            }
            
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                if let error = error {
                    errorMessage = error.localizedDescription
                    print("Failed to sign in: \(error.localizedDescription)")
                } else if let firebaseUser = result?.user {
                    print("Successfully signed in as \(firebaseUser.email ?? "")")
                    
                    // Update UserModel with current Firebase credentials
                    user.email = firebaseUser.email ?? ""
                    user.username = firebaseUser.displayName ?? "User"
                    
                    if rememberMe {
                        UserDefaults.standard.set(firebaseUser.uid, forKey: "uid")
                    }
                    
                    // Navigate to home
                    currentScreen = .home
                }
            }
        }
    }
