import SwiftUI

struct SignOutView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel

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

                VStack(spacing: 24) {
                    VStack(spacing: 16) {
                        Image("profile-pic")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 90, height: 90)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white.opacity(0.6), lineWidth: 2))
                        
                        Text("Continue as")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.system(size: 14))
                        
                        // Display username from UserModel
                        Text(user.username)
                            .foregroundColor(Color(red: 120/255, green: 140/255, blue: 255/255))
                            .font(.system(size: 16, weight: .bold))
                        
                        PrimaryButton(title: "CONTINUE") {
                            currentScreen = .home
                        }
                        .frame(width: 200)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 12) {
                        OutlineButton(title: "Log into another account") {
                            currentScreen = .signIn
                        }
                        OutlineButton(title: "Create New Account") {
                            currentScreen = .signUp
                        }
                    }
                }
                
                Spacer()
            }
            .padding()
        }
    }
}
