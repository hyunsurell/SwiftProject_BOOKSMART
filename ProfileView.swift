import SwiftUI

struct ProfileView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel

    @State private var showSavedBanner: Bool = false

    var body: some View {
        ZStack {
            LinearGradient.bookSmartBackground
                .ignoresSafeArea()

            VStack(spacing: 20) {
                // Top Bar
                HStack {
                    Button(action: { currentScreen = .home }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .medium))
                    }
                    Spacer()
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 60)
                }
                .padding(.horizontal)
                .padding(.top, 20)

                // Banner
                if showSavedBanner {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.white)
                        Text("Changes saved")
                            .foregroundColor(.white)
                            .font(.subheadline)
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .background(Color.green.opacity(0.9))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 25) {
                        HStack {
                            // profile image
                            if let ui = user.profileUIImage {
                                Image(uiImage: ui)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                            } else {
                                Image("profile-pic")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                            }

                            VStack(alignment: .leading, spacing: 5) {
                                Text(user.username)
                                    .foregroundColor(.white)
                                    .font(.system(size: 18, weight: .bold))

                                Text(user.email)
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(.system(size: 14))

                                Text("Change profile picture")
                                    .foregroundColor(.yellow)
                                    .font(.system(size: 13, weight: .medium))
                            }

                            Spacer()

                            // button - navigate to EditProfileView
                            Button(action: { currentScreen = .editProfile }) {
                                Image(systemName: "square.and.pencil")
                                    .foregroundColor(.white)
                                    .font(.system(size: 20))
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.4), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            currentScreen = .editProfile
                        }

                        // First Row
                        HStack {
                            ProfileItem(icon: "wallet.pass", label: "Wallet")
                            Spacer()
                            ProfileItem(icon: "shippingbox", label: "Shipped")
                            Spacer()
                            ProfileItem(icon: "tray.and.arrow.down", label: "To Receive")
                            Spacer()
                            ProfileItem(icon: "star.bubble", label: "Review")
                            Spacer()
                            ProfileItem(icon: "arrow.uturn.left", label: "Returns")
                        }
                        .padding(.horizontal)

                        Divider().background(Color.white.opacity(0.3)).padding(.horizontal)

                        // Second Row
                        HStack {
                            ProfileItem(icon: "heart", label: "Likes")
                            Spacer()
                            ProfileItem(icon: "ticket", label: "Coupons")
                            Spacer()
                            ProfileItem(icon: "bag", label: "My\nPurchases")
                            Spacer()
                            ProfileItem(icon: "headphones", label: "Customer\nService")
                            Spacer()
                            ProfileItem(icon: "percent", label: "Points")
                        }
                        .padding(.horizontal)

                        Divider().background(Color.white.opacity(0.3)).padding(.horizontal)

                        // Third Row
                        VStack(alignment: .leading, spacing: 20) {
                            ProfileMenuItem(icon: "dollarsign.square", label: "Digital Purchase")
                            Divider().background(Color.white.opacity(0.3))
                            ProfileMenuItem(icon: "books.vertical", label: "My Collection")
                            Divider().background(Color.white.opacity(0.3))
                            ProfileMenuItem(icon: "person.2", label: "Favorite Authors")
                            Divider().background(Color.white.opacity(0.3))

                            // Recently Viewed Section
                            Text("Recently Viewed")
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .bold))

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    BookCard(image: "twilight", title: "Life and Death: Twilight Reimagined", author: "Stephenie Meyer", price: "₱690.45")
                                    BookCard(image: "shadow-and-bone", title: "Shadow and Bone", author: "Leigh Bardugo", price: "₱980.77")
                                    BookCard(image: "percy-jackson", title: "Percy Jackson: The Last Olympian", author: "Rick Riordan", price: "₱547.17")
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.horizontal)

                        Spacer()
                    }
                }

                // Bottom nav
                HStack {
                    Spacer()
                    Button { currentScreen = .collection } label: {
                        Image(systemName: "square.grid.2x2")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Spacer()
                    Button { currentScreen = .search } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Spacer()
                    Button { currentScreen = .home } label: {
                        Image(systemName: "house.fill")
                            .foregroundColor(.white)
                            .font(.system(size: 22))
                    }
                    Spacer()
                    Button { currentScreen = .cart } label: {
                        Image(systemName: "cart.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Spacer()
                    Image(systemName: "person")
                        .foregroundColor(.yellow)
                        .font(.system(size: 22))
                    Spacer()
                }
                .padding(.vertical, 15)
                .background(Color.clear)
            }
        }
        // Show brief banner when notificaton fired
        .onReceive(NotificationCenter.default.publisher(for: .profileSaved)) { _ in
            withAnimation { showSavedBanner = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation { showSavedBanner = false }
            }
        }
    }
}

// MARK: - Profile Item
struct ProfileItem: View {
    var icon: String
    var label: String
    var iconSize: CGFloat = 22 
    
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: iconSize, height: iconSize)
                .foregroundColor(.white)
            
            Text(label)
                .foregroundColor(.white)
                .font(.system(size: 12))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - Menu Item
struct ProfileMenuItem: View {
    var icon: String
    var label: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white)
                .font(.system(size: 20))
            Text(label)
                .foregroundColor(.white)
                .font(.system(size: 16))
            Spacer()
        }
    }
}

// MARK: - Book Card
struct BookCard: View {
    var image: String
    var title: String
    var author: String
    var price: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 160)
                .cornerRadius(12)
            
            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 14, weight: .bold))
                .lineLimit(2)
            
            Text(author)
                .foregroundColor(.white.opacity(0.7))
                .font(.system(size: 12))
            
            Text(price)
                .foregroundColor(.yellow)
                .font(.system(size: 14, weight: .semibold))
        }
        .frame(width: 140)
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
}
