import SwiftUI

// MARK: - SearchView
struct SearchView: View {
    @Binding var currentScreen: AuthScreen
    @Binding var searchText: String
    var allBooks: [Book]
    @Binding var cartItems: [Book]

    // filtered books based on search text
    private var filteredBooks: [Book] {
        if searchText.isEmpty { return [] }
        return allBooks.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 24/255, green: 0/255, blue: 64/255),
                    Color(red: 15/255, green: 0/255, blue: 96/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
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

                        // Search Bar
                        HStack(spacing: 10) {
                            TextField("Search Book", text: $searchText)
                                .padding(.vertical, 10)
                                .padding(.horizontal, 15)
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(25)
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))

                            Button(action: {
                            }) {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.black)
                                    .padding()
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                        .padding(.horizontal, 20)

                        // Search Results
                        if filteredBooks.isEmpty && !searchText.isEmpty {
                            Text("No results found")
                                .foregroundColor(Color.white.opacity(0.7))
                                .padding(.top, 20)
                        } else {
                            LazyVStack(spacing: 12) {
                                ForEach(filteredBooks) { book in
                                    SearchBookRow(book: book, cartItems: $cartItems)
                                }
                            }
                        }

                        Spacer(minLength: 100)
                    }
                    .padding(.bottom, 80)
                }

                // Bottom Navigation
                HStack(spacing: 40) {
                    Button { currentScreen = .collection } label: { Image(systemName: "square.grid.2x2") }
                    Button { currentScreen = .search } label: { Image(systemName: "magnifyingglass") }
                    Button { currentScreen = .home } label: { Image(systemName: "house.fill") }
                    Button { currentScreen = .cart } label: { Image(systemName: "cart.fill") }
                    Button { currentScreen = .profile } label: { Image(systemName: "person.fill") }
                }
                .font(.system(size: 22))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Color.white.opacity(0.08))
            }
        }
    }
}

// MARK: - SearchBookRow
private struct SearchBookRow: View {
    let book: Book
    @Binding var cartItems: [Book]
    @State private var isAdded: Bool = false

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(book.image)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 90)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 6) {
                Text(book.title)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                Text(book.author)
                    .foregroundColor(.gray)
                    .font(.subheadline)
                Text("₱\(book.price, specifier: "%.2f")")
                    .foregroundColor(.yellow)
                    .fontWeight(.bold)
            }

            Spacer()

            Button(action: {
                if !cartItems.contains(where: { $0.id == book.id }) {
                    cartItems.append(book)
                }
                withAnimation(.easeInOut(duration: 0.2)) {
                    isAdded = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isAdded = false
                    }
                }
            }) {
                Text(isAdded ? "ADDED" : "Add to Cart")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 90, height: 30)
                    .background(Color.blue)
                    .cornerRadius(12)
                    .animation(.easeInOut, value: isAdded)
            }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
        .padding(.horizontal, 20)
    }
}

// MARK: - Preview
struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        let sampleBooks = [
            Book(image: "tb1", title: "The Fellowship of the Ring", author: "J.R.R. Tolkien", price: 892.66),
            Book(image: "Twilight 1", title: "Twilight", author: "Stephenie Meyer", price: 917.88),
            Book(image: "Philosophers-Stone", title: "Harry Potter and the Philosopher's Stone", author: "J.K. Rowling", price: 917.88)
        ]
        SearchView(
            currentScreen: .constant(.search),
            searchText: .constant(""),
            allBooks: sampleBooks,
            cartItems: .constant([])
        )
    }
}
