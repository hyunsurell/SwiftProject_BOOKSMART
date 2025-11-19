import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = false
    @State private var darkModeEnabled = false

    @Environment(\.dismiss) private var dismiss

    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel

    var body: some View {
        ZStack {
            Color(red: 6/255, green: 0/255, blue: 64/255)
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                    .padding(.leading)
                    Spacer()
                }
                
                HStack {
                    Text("MENU")
                        .font(.system(size: 14))
                        .frame(maxWidth: .infinity, alignment: .center)
                        .foregroundColor(.gray)
                        .padding(.leading)
                    Spacer()
                }
                .padding(.top)

                VStack {
                    Spacer().frame(height: 20)
                    
                    VStack(spacing: 12) {
                        Text("WHO’S SIGNED IN?")
                            .font(.system(size: 14, weight: .semibold))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.purple, lineWidth: 1)
                            )
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // Profile Image
                        if let ui = user.profileUIImage {
                            Image(uiImage: ui)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 80, height: 80)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        } else {
                            Image("profile-pic")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 80, height: 80)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        }
                        Text(user.username)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(user.email)
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    
                    Spacer().frame(height: 20)
                    
                    Divider().background(Color.purple)
                    
                    VStack(spacing: 20) {
                        HStack {
                            Image(systemName: "bell")
                                .foregroundColor(.white)
                            Text("Notifications")
                                .foregroundColor(.white)
                            Spacer()
                            Toggle("", isOn: $notificationsEnabled)
                                .labelsHidden()
                        }
                        
                        HStack {
                            Image(systemName: "moon.fill")
                                .foregroundColor(.white)
                            Text("Dark Mode")
                                .foregroundColor(.white)
                            Spacer()
                            Toggle("", isOn: $darkModeEnabled)
                                .labelsHidden()
                        }
                        
                        menuRow(icon: "waveform.path.ecg", title: "Screen Time")
                        menuRow(icon: "gearshape", title: "Settings")
                        menuRow(icon: "info.circle", title: "About")
                        menuRow(icon: "lock.fill", title: "Privacy Policy")
                        
                        Button {
                            dismiss()
                            currentScreen = .signOut
                        } label: {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .foregroundColor(.white)
                                Text("Log Out")
                                    .foregroundColor(.white)
                                Spacer()
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 12)
                    
                    Spacer().frame(height: 30)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.purple, lineWidth: 1)
                        .padding()
                )
                
                VStack {
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 70)
                        .padding(.bottom, 40)
                }
                
                Spacer()
            }
        }
    }
    
    func menuRow(icon: String, title: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white)
            Text(title)
                .foregroundColor(.white)
            Spacer()
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView(currentScreen: .constant(.home), user: UserModel())
    }
}
