import SwiftUI
import PhotosUI

extension Notification.Name {
    static let profileSaved = Notification.Name("profileSaved")
}

struct EditProfileView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel

    @State private var tempName: String
    @State private var tempUsername: String
    @State private var tempBirthday: String
    @State private var tempEmail: String
    @State private var tempPassword: String
    @State private var tempUIImage: UIImage?
    @State private var tempAddress: String
    @State private var tempMobileNumber: String

    // photo picker
    @State private var selectedImageItem: PhotosPickerItem?
    @State private var isEditing: Bool = true

    init(currentScreen: Binding<AuthScreen>, user: UserModel) {
        self._currentScreen = currentScreen
        self._user = ObservedObject(wrappedValue: user)

        _tempName = State(initialValue: user.name)
        _tempUsername = State(initialValue: user.username)
        _tempBirthday = State(initialValue: user.birthday)
        _tempEmail = State(initialValue: user.email)
        _tempPassword = State(initialValue: user.password)
        _tempUIImage = State(initialValue: user.profileUIImage)
        _tempAddress = State(initialValue: user.address)
        _tempMobileNumber = State(initialValue: user.mobileNumber)
    }

    var body: some View {
        ZStack {
            LinearGradient.bookSmartBackground
                .ignoresSafeArea()

            VStack(spacing: 24) {
                // Top bar
                HStack {
                    Button(action: {
                        currentScreen = .profile
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Spacer()
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                }
                .padding(.horizontal)
                .padding(.top, 8)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        HStack {
                            Text("Edit Profile")
                                .font(.headline)
                                .foregroundColor(.white)
                            Spacer()
                            Button(action: {
                                withAnimation { isEditing.toggle() }
                            }) {
                                Text(isEditing ? "Cancel" : "Edit Profile")
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color.purple, lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.horizontal)

                        // profile photo + picker card
                        VStack(spacing: 16) {
                            ZStack {
                                if let ui = tempUIImage {
                                    Image(uiImage: ui)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 100)
                                        .clipShape(Circle())
                                } else {
                                    Image("profile-pic")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 100)
                                        .clipShape(Circle())
                                }

                                Circle()
                                    .fill(Color.black.opacity(0.25))
                                    .frame(width: 100, height: 100)

                                PhotosPicker(selection: $selectedImageItem, matching: .images) {
                                    Image(systemName: "camera.fill")
                                        .foregroundColor(.white)
                                        .font(.system(size: 24))
                                }
                                .disabled(!isEditing)
                            }

                            Text("Change photo")
                                .foregroundColor(.white)
                                .font(.subheadline)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.purple.opacity(0.6), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        .onChange(of: selectedImageItem) { newItem in
                            Task {
                                if let data = try? await newItem?.loadTransferable(type: Data.self),
                                   let ui = UIImage(data: data) {
                                    tempUIImage = ui
                                }
                            }
                        }

                        VStack(spacing: 18) {
                            if isEditing {
                                EditableProfileField(label: "Name", text: $tempName)
                                EditableProfileField(label: "Username", text: $tempUsername)
                                EditableProfileField(label: "Birthday", text: $tempBirthday)
                                EditableProfileField(label: "Email", text: $tempEmail)
                                EditableProfileField(label: "Password", text: $tempPassword, isSecure: true)
                                EditableProfileField(label: "Address", text: $tempAddress)
                                EditableProfileField(label: "Mobile Number", text: $tempMobileNumber)
                            } else {
                                ProfileField(label: "Name", value: tempName)
                                ProfileField(label: "Username", value: tempUsername)
                                ProfileField(label: "Birthday", value: tempBirthday)
                                ProfileField(label: "Email", value: tempEmail)
                                ProfileField(label: "Password", value: tempPassword)
                                ProfileField(label: "Address", value: tempAddress)
                                ProfileField(label: "Mobile Number", value: tempMobileNumber)
                            }
                        }
                        .padding(.horizontal)

                        Button(action: {
                            user.name = tempName
                            user.username = tempUsername
                            user.birthday = tempBirthday
                            user.email = tempEmail
                            user.password = tempPassword
                            user.address = tempAddress
                            user.mobileNumber = tempMobileNumber
                            if let newImg = tempUIImage {
                                user.profileUIImage = newImg
                            }

                            currentScreen = .profile

                            DispatchQueue.main.async {
                                NotificationCenter.default.post(name: .profileSaved, object: nil)
                            }
                        }) {
                            Text("SAVE")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.purple, lineWidth: 1)
                                )
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
    }
}

// MARK: - subviews
struct ProfileField: View {
    var label: String
    var value: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                Text(value)
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.purple.opacity(0.4), lineWidth: 1)
        )
    }
}

struct EditableProfileField: View {
    var label: String
    @Binding var text: String
    var isSecure: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.white)
                .fontWeight(.semibold)

            if isSecure {
                SecureField("", text: $text)
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 10)
                    .background(Color.white.opacity(0.03))
                    .cornerRadius(8)
            } else {
                TextField("", text: $text)
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 10)
                    .background(Color.white.opacity(0.03))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.purple.opacity(0.4), lineWidth: 1)
        )
    }
}
