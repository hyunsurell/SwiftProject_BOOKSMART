import SwiftUI

enum AuthScreen {
    case signOut
    case signIn
    case signUp
    case home
    case search
    case profile
    case collection
    case cart
    case editProfile
    case checkout(selectedBooks: [Book])
    case gcashPayment(selectedBooks: [Book])
    case submit(purchasedBooks: [Book])
}
