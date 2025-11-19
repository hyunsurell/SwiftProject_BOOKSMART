import SwiftUI

struct AuthFlowView: View {
    @State private var currentScreen: AuthScreen = .signIn

    @StateObject private var user = UserModel()
    @State private var selectedBooks: [Book] = []
    @State private var purchasedBooks: [Book] = []
    @State private var cartBooks: [Book] = []
    @State private var searchText: String = ""

    // Combine all books from collection
    private var allBooks: [Book] {
        
        return [
            // The Lord of the Rings
            Book(image: "tb1", title: "The Fellowship of the Ring", author: "J.R.R. Tolkien", price: 892.66),
            Book(image: "tb2", title: "The Two Towers", author: "J.R.R. Tolkien", price: 873.58),
            Book(image: "tb3", title: "The Return of the King", author: "J.R.R. Tolkien", price: 857.88),

            // Twilight
            Book(image: "Twilight 1", title: "Twilight", author: "Stephenie Meyer", price: 917.88),
            Book(image: "new-moon", title: "New Moon", author: "Stephenie Meyer", price: 770.33),
            Book(image: "eclipse", title: "Eclipse", author: "Stephenie Meyer", price: 980.78),
            Book(image: "breaking-dawn", title: "Breaking Dawn", author: "Stephenie Meyer", price: 718.86),
            Book(image: "twilight", title: "Midnight Sun", author: "Stephenie Meyer", price: 869.45),

            // Harry Potter
            Book(image: "Philosophers-Stone", title: "Harry Potter and the Philosopher's Stone", author: "J.K. Rowling", price: 917.88),
            Book(image: "Chamber-of-Secrets", title: "Harry Potter and the Chamber of Secrets", author: "J.K. Rowling", price: 912.05),
            Book(image: "Prisoner-of-Azkaban", title: "Harry Potter and the Prisoner of Azkaban", author: "J.K. Rowling", price: 947.69),
            Book(image: "Goblet-of-Fire", title: "Harry Potter and the Goblet of Fire", author: "J.K. Rowling", price: 889.21),
            Book(image: "Order-of-the-Phoenix", title: "Harry Potter and the Order of the Phoenix", author: "J.K. Rowling", price: 905.76),
            Book(image: "Half-Blood-Prince", title: "Harry Potter and the Half Blood Prince", author: "J.K. Rowling", price: 852.12),
            Book(image: "Deathly-Hallows", title: "Harry Potter and the Deathly Hallows", author: "J.K. Rowling", price: 928.44),
            Book(image: "Harry-Potter", title: "Harry Potter and the Cursed Child", author: "J.K. Rowling", price: 1140.79),

            // Percy Jackson
            Book(image: "lightning-thief", title: "The Lightning Thief", author: "Rick Riordan", price: 627.62),
            Book(image: "sea-of-monsters", title: "The Sea of Monsters", author: "Rick Riordan", price: 689.05),
            Book(image: "titans-curse", title: "The Titan’s Curse", author: "Rick Riordan", price: 613.92),
            Book(image: "battle-of-the-labyrinth", title: "The Battle of the Labyrinth", author: "Rick Riordan", price: 721.52),
            Book(image: "percy-jackson", title: "The Last Olympian", author: "Rick Riordan", price: 707.21),

            // Fantasy
            Book(image: "glow-of-the-everflame", title: "Glow of the Everflame", author: "Penn Cole", price: 823.89),
            Book(image: "the-vampire-diaries", title: "The Vampire Diaries", author: "L.J. Smith", price: 519.78),
            Book(image: "shadow-and-bone", title: "Shadow and Bone", author: "Leigh Bardugo", price: 889.77),
            Book(image: "the-ballad-of-never-after", title: "The Ballad of Never After", author: "Stephanie Garber", price: 597.75),
            Book(image: "the-ballad-of-songbirds-and-snakes", title: "The Ballad of Songbirds and Snakes", author: "Suzzane Collins", price: 705.33),
            Book(image: "Six_of_Crows", title: "Six of Crows", author: "Leigh Bardugo", price: 753.29),

            // Romance
            Book(image: "the-summer-i-turned-pretty", title: "The Summer I Turned Pretty", author: "Jenny Han", price: 684.05),
            Book(image: "bridgerton", title: "Bridgerton: The Duke and I", author: "Julia Quinn", price: 711.46),
            Book(image: "a-court-of-thorns-and-roses", title: "A Court of Thorns and Roses", author: "Sarah J. Maas", price: 974.48),
            Book(image: "the-fault-in-our-stars", title: "The Fault in Our Stars", author: "John Green", price: 597.35),
            Book(image: "love-hypothesis", title: "The Love Hypothesis", author: "Julia Quinn", price: 711.46),
            Book(image: "the-sun-and-her-flowers", title: "The Sun and Her Flowers", author: "Rupi Kaur", price: 415.05),
            Book(image: "the-seven-husbands-of-evelyn-hugo", title: "The Seven Husbands of Evelyn Hugo", author: "Taylor Jenkins Reid", price: 925.02),
            Book(image: "pride-and-prejudice", title: "Pride and Prejudice", author: "Jane Austen", price: 868.13),

            // Horror
            Book(image: "dracula", title: "Dracula", author: "Bram Stoker", price: 542.90),
            Book(image: "frankenstein", title: "Frankenstein", author: "Mary Shelley", price: 770.66),
            Book(image: "hill-house", title: "The Haunting of Hill House", author: "Shirley Jackson", price: 781.15),
            Book(image: "it", title: "It", author: "Stephen King", price: 899.90),
            Book(image: "interview-with-the-vampire", title: "Interview with the Vampire", author: "Anne Rice", price: 643.22)
        ]
    }

    var body: some View {
        switch currentScreen {

        case .signOut:
            SignOutView(currentScreen: $currentScreen, user: user)

        case .signIn:
            SignInView(currentScreen: $currentScreen, user: user)
            
        case .signUp:
            SignUpView(currentScreen: $currentScreen, user: user)
            
        case .home:
            HomeView(currentScreen: $currentScreen, user: user, selectedBooks: $selectedBooks)
            
        case .collection:
            CollectionView(
                currentScreen: $currentScreen,
                selectedBooks: $selectedBooks,
                cartBooks: $cartBooks
            )

        case .cart:
            CartView(
                currentScreen: $currentScreen,
                cartBooks: $cartBooks
            )

        case .checkout(let selectedBooks):
            CheckOutView(
                currentScreen: $currentScreen,
                user: user,
                selectedBooks: .constant(selectedBooks),
                purchasedBooks: $purchasedBooks
            )

        case .gcashPayment:
            GCashPaymentView(
                currentScreen: $currentScreen,
                user: user,
                selectedBooks: $selectedBooks
            )

        case .submit:
            SubmitView(
                currentScreen: $currentScreen,
                purchasedBooks: $purchasedBooks
            )

        case .profile:
            ProfileView(currentScreen: $currentScreen, user: user)

        case .editProfile:
            EditProfileView(currentScreen: $currentScreen, user: user)

        case .search:
            SearchView(
                currentScreen: $currentScreen,
                searchText: $searchText,
                allBooks: allBooks,
                cartItems: $cartBooks
            )
        }
    }
}
