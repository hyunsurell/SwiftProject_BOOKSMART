import SwiftUI

struct CollectionView: View {
    @Binding var currentScreen: AuthScreen
    @Binding var selectedBooks: [Book]
    @Binding var cartBooks: [Book]
    @State private var searchText: String = ""

    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.0, blue: 0.35),
                    Color(red: 0.0, green: 0.1, blue: 0.6)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                // Top Bar
                HStack {
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 50)

                    Spacer()

                    Button(action: {}) {
                        HStack(spacing: 6) {
                            Text("COLLECTION")
                                .foregroundColor(.white)
                                .font(.system(size: 14, weight: .bold))
                            Image(systemName: "square.grid.2x2")
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 20)

                // Search Bar
                HStack {
                    TextField("Search here!", text: $searchText)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(8)
                        .foregroundColor(.white)

                    Button(action: {
                        currentScreen = .search
                    }) {
                        Text("SEARCH")
                            .foregroundColor(.white)
                            .font(.system(size: 12, weight: .bold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(Color.purple)
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 30) {
                        // Book Sections
                        BookSection(title: "The Lord of the Rings", books: [
                            ("tb1", "The Fellowship of the Ring", "J.R.R. Tolkien", "₱892.66"),
                            ("tb2", "The Two\nTowers", "J.R.R. Tolkien", "₱873.58"),
                            ("tb3", "The Return of the King", "J.R.R. Tolkien", "₱857.88")
                        ], cartBooks: $cartBooks)

                        BookSection(title: "Twilight", books: [
                            ("Twilight 1", "Twilight", "Stephenie Meyer", "₱917.88"),
                            ("new-moon", "New Moon", "Stephenie Meyer", "₱770.33"),
                            ("eclipse", "Eclipse", "Stephenie Meyer", "₱980.78"),
                            ("breaking-dawn", "Breaking Dawn", "Stephenie Meyer", "₱718.86"),
                            ("twilight", "Midnight Sun", "Stephenie Meyer", "₱869.45")
                        ], cartBooks: $cartBooks)

                        BookSection(title: "Harry Potter", books: [
                            ("Philosophers-Stone", "Harry Potter and the Philosopher's Stone", "J.K. Rowling", "₱917.88"),
                            ("Chamber-of-Secrets", "Harry Potter and the Chamber of Secrets", "J.K. Rowling", "₱912.05"),
                            ("Prisoner-of-Azkaban", "Harry Potter and the Prisoner of Azkaban", "J.K. Rowling", "₱947.69"),
                            ("Goblet-of-Fire", "Harry Potter and the Goblet of Fire", "J.K. Rowling", "₱889.21"),
                            ("Order-of-the-Phoenix", "Harry Potter and the Order of the Phoenix", "J.K. Rowling", "₱905.76"),
                            ("Half-Blood-Prince", "Harry Potter and the Half Blood Prince", "J.K. Rowling", "₱852.12"),
                            ("Deathly-Hallows", "Harry Potter and the Deathly Hallows", "J.K. Rowling", "₱928.44"),
                            ("Harry-Potter", "Harry Potter and the Cursed Child", "J.K. Rowling", "₱1,140.79")
                        ], cartBooks: $cartBooks)

                        BookSection(title: "Percy Jackson", books: [
                            ("lightning-thief", "The Lightning Thief", "Rick Riordan", "₱627.62"),
                            ("sea-of-monsters", "The Sea of Monsters", "Rick Riordan", "₱689.05"),
                            ("titans-curse", "The Titan’s Curse", "Rick Riordan", "₱613.92"),
                            ("battle-of-the-labyrinth", "The Battle of the Labyrinth", "Rick Riordan", "₱721.52"),
                            ("percy-jackson", "The Last Olympian", "Rick Riordan", "₱707.21")
                        ], cartBooks: $cartBooks)

                        BookSection(title: "Fantasy", books: [
                            ("glow-of-the-everflame", "Glow of the Everflame", "Penn Cole", "₱823.89"),
                            ("the-vampire-diaries", "The Vampire Diaries", "L.J. Smith", "₱519.78"),
                            ("shadow-and-bone", "Shadow and Bone", "Leigh Bardugo", "₱889.77"),
                            ("heartless-hunter", "Heartless Hunter", "Kristen Ciccarelli", "₱640.17"),
                            ("the-ballad-of-never-after", "The Ballad of Never After", "Stephanie Garber", "₱597.75"),
                            ("the-ballad-of-songbirds-and-snakes", "The Ballad of Songbirds and Snakes", "Suzzane Collins", "₱705.33"),
                            ("Six_of_Crows", "Six of Crows", "Leigh Bardugo", "₱753.29")
                        ], cartBooks: $cartBooks)

                        BookSection(title: "Romance", books: [
                            ("the-summer-i-turned-pretty", "The Summer I Turned Pretty", "Jenny Han", "₱684.05"),
                            ("bridgerton", "Bridgerton: The Duke and I", "Julia Quinn", "₱711.46"),
                            ("a-court-of-thorns-and-roses", "A Court of Thorns and Roses", "Sarah J. Maas", "₱974.48"),
                            ("the-fault-in-our-stars", "The Fault in Our Stars", "John Green", "₱597.35"),
                            ("love-hypothesis", "The Love Hypothesis", "Julia Quinn", "₱711.46"),
                            ("the-seven-husbands-of-evelyn-hugo", "The Seven Husbands of Evelyn Hugo", "Taylor Jenkins Reid", "₱925.02"),
                            ("pride-and-prejudice", "Pride and Prejudice", "Jane Austen", "₱868.13"),
                            ("the-sun-and-her-flowers", "The Sun and Her Flowers", "Rupi Kaur", "₱415.05")
                        ], cartBooks: $cartBooks)
                        
                        BookSection(title: "Horror", books: [
                            ("dracula", "Dracula\n", "Bram Stoker", "₱542.90"),
                            ("frankenstein", "Frankenstein\n", "Mary Shelley", "₱770.66"),
                            ("hill-house", "The Haunting of Hill House", "Shirley Jackson", "₱781.15"),
                            ("it", "It\n", "Stephen King", "₱899.90"),
                            ("interview-with-the-vampire", "Interview with the Vampire", "Anne Rice", "₱643.22")
                        ], cartBooks: $cartBooks)
                    }
                    .padding(.bottom, 80)
                }

                // Bottom Navigation
                HStack(spacing: 40) {
                    Image(systemName: "square.grid.2x2")
                        .foregroundColor(.white)
                        .font(.title2)

                    Button { currentScreen = .search } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                            .font(.title2)
                    }

                    Button { currentScreen = .home } label: {
                        Image(systemName: "house.fill")
                            .foregroundColor(.white)
                            .font(.system(size: 22))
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
            }
        }
    }
}

// MARK: - Book Section
struct BookSection: View {
    var title: String
    var books: [(String, String, String, String)]
    @Binding var cartBooks: [Book]

    @State private var addedStates: [String: Bool] = [:]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title.uppercased())
                    .foregroundColor(.white)
                    .font(.system(size: 18, weight: .bold))
                Spacer()
                Button(action: {}) {
                    Text("MORE LIKE THIS")
                        .foregroundColor(.white)
                        .font(.system(size: 10, weight: .bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.2))
                        .cornerRadius(10)
                }
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 3), spacing: 20) {
                ForEach(books, id: \.0) { book in
                    VStack(spacing: 8) {
                        Image(book.0)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 150)
                            .cornerRadius(10)
                        Text(book.1)
                            .foregroundColor(.white)
                            .font(.system(size: 12, weight: .bold))
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                            .frame(width: 100)
                        Text(book.2)
                            .foregroundColor(.white.opacity(0.7))
                            .font(.system(size: 10))
                        Text(book.3)
                            .foregroundColor(.yellow)
                            .font(.system(size: 12, weight: .semibold))

                        // Add to Cart Button
                        Button(action: {
                            let priceDouble = Double(book.3.replacingOccurrences(of: "₱", with: "")) ?? 0
                            let newBook = Book(image: book.0, title: book.1, author: book.2, price: priceDouble)

                            if !cartBooks.contains(where: { $0.title == newBook.title }) {
                                cartBooks.append(newBook)

                                withAnimation(.easeIn(duration: 0.2)) {
                                    addedStates[book.0] = true
                                }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                                    withAnimation(.easeOut(duration: 0.2)) {
                                        addedStates[book.0] = false
                                    }
                                }
                            }
                        }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.purple)
                                    .frame(height: 28)

                                Text(addedStates[book.0] == true ? "ADDED" : "ADD TO CART")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .multilineTextAlignment(.center)
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .frame(width: 110)
                }
            }
        }
        .padding(.horizontal)
    }
}
