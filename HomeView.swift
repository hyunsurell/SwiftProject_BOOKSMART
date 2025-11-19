import SwiftUI

struct HomeView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel
    @Binding var selectedBooks: [Book]
    @State private var showMenu = false

    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color(red: 0.05, green: 0.0, blue: 0.3), Color(red: 0.0, green: 0.1, blue: 0.6)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // Top Bar
                    HStack {
                        Image("booksmart-logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 140, height: 60)
                        
                        Spacer()
                        
                        Button(action: { showMenu = true }) {
                            Image(systemName: "line.3.horizontal")
                                .foregroundColor(.white)
                                .font(.title2)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)

                    // Hero Section
                    HStack {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("BOOKSMART")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            Text("Your next escape is one click away!")
                                .font(.system(size: 12))
                                .foregroundColor(.white)

                            HStack(spacing: 12) {
                                Button(action: { currentScreen = .collection }) {
                                    Text("BEST SELLING")
                                        .font(.system(size: 10))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 12)
                                        .foregroundColor(.white)
                                        .background(Color.black.opacity(0.2))
                                        .cornerRadius(20)
                                }

                                Button(action: { currentScreen = .collection }) {
                                    Text("BUY BOOKS")
                                        .font(.system(size: 10))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 12)
                                        .foregroundColor(.white)
                                        .background(
                                            LinearGradient(
                                                gradient: Gradient(colors: [Color.purple, Color.blue]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(20)
                                }
                            }
                        }

                        Spacer()

                        Image("book-hero")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 160, height: 160)
                    }
                    .padding(.horizontal)

                    // Featured Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("FEATURED")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .center)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(alignment: .top, spacing: 16) {
                                ForEach([
                                    ("the-seven-husbands-of-evelyn-hugo", "The Seven Husbands of Evelyn Hugo", "₱850.00"),
                                    ("pride-and-prejudice", "Pride and Prejudice", "₱720.00"),
                                    ("Six_of_Crows", "Six of Crows", "₱950.00"),
                                    ("the-sun-and-her-flowers", "The Sun and Her Flowers", "₱630.00"),
                                    ("milk-and-honey", "Milk and Honey", "₱540.00")
                                ], id: \.0) { book in
                                    VStack(spacing: 6) {
                                        Image(book.0)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 100, height: 150)
                                            .cornerRadius(10)

                                        Text(book.1)
                                            .font(.caption)
                                            .foregroundColor(.white)
                                            .multilineTextAlignment(.center)
                                            .lineLimit(2)
                                            .frame(width: 100, height: 34, alignment: .top)
                                        
                                        Text(book.2)
                                            .font(.caption2)
                                            .foregroundColor(.yellow)
                                            .frame(height: 14)
                                    }
                                    .frame(width: 110, alignment: .top)
                                }
                            }
                            .padding(.horizontal)
                        }

                        Button(action: { currentScreen = .collection }) {
                            Text("SEE MORE")
                                .font(.system(size: 15))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 12)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .background(Color.black.opacity(0.2))
                                .cornerRadius(20)
                        }
                        .padding(.top, 10)
                    }
                    .padding(.horizontal)

                    // Best Selling Section
                    VStack(spacing: 12) {
                        Text("BEST SELLING")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .center)

                        HStack(spacing: 24) {
                            // Left Column
                            VStack(spacing: 12) {
                                Image("hp-font")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 130)
                                    .frame(maxWidth: .infinity, alignment: .center)

                                VStack(spacing: 12) {
                                    Button(action: { currentScreen = .cart }) {
                                        Text("BUY NOW")
                                            .font(.system(size: 12))
                                            .padding(.horizontal, 42)
                                            .padding(.vertical, 12)
                                            .foregroundColor(.white)
                                            .background(Color.black.opacity(0.2))
                                            .cornerRadius(20)
                                    }

                                    Button(action: { currentScreen = .collection }) {
                                        Text("VIEW COLLECTION")
                                            .font(.system(size: 12))
                                            .padding(.horizontal, 15)
                                            .padding(.vertical, 12)
                                            .foregroundColor(.white)
                                            .background(
                                                LinearGradient(
                                                    gradient: Gradient(colors: [Color.purple, Color.blue]),
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                            )
                                            .cornerRadius(20)
                                    }
                                }
                            }

                            // Right Column
                            VStack(spacing: 8) {
                                Image("Harry-Potter")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 120, height: 160)
                                    .cornerRadius(12)

                                Spacer()

                                Text("Best Book of\n  the Month")
                                    .foregroundColor(.white)
                                    .font(.system(size: 13))
                                    .multilineTextAlignment(.center)

                                Text("₱1,140.79")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                            }
                            .offset(x: -24)
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 80)
                }
            }

            // Bottom Navigation
            VStack {
                Spacer()

                HStack(spacing: 40) {
                    Button { currentScreen = .collection } label: {
                        Image(systemName: "square.grid.2x2")
                            .foregroundColor(.white)
                            .font(.title2)
                    }

                    Button { currentScreen = .search } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                            .font(.title2)
                    }

                    Button { currentScreen = .home } label: {
                        Image(systemName: "house.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }

                    Button { currentScreen = .cart } label: {
                        Image(systemName: "cart.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }

                    Button { currentScreen = .profile } label: {
                        Image(systemName: "person.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .center)
                .background(Color.black.opacity(0.25))
            }
        }
        .fullScreenCover(isPresented: $showMenu) {
            SettingsView(currentScreen: $currentScreen, user: user)
        }
    }
}
