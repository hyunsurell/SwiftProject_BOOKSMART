import SwiftUI

struct SubmitView: View {
    @Binding var currentScreen: AuthScreen
    @Binding var purchasedBooks: [Book]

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

            VStack(spacing: 20) {
                HStack {
                    Button(action: { currentScreen = .home }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Text("ORDER SUMMARY")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    Spacer()
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                }
                .padding(.horizontal)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Your Purchase")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.bottom, 8)

                        ForEach(purchasedBooks) { book in
                            HStack(spacing: 12) {
                                Image(book.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 90)
                                    .cornerRadius(8)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(book.title)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                    Text(book.author)
                                        .foregroundColor(.gray)
                                    Text("₱\(book.price, specifier: "%.2f") x\(book.quantity)")
                                        .foregroundColor(.yellow)
                                        .fontWeight(.bold)
                                }
                                Spacer()
                            }
                        }
                    }
                    .padding()
                }

                Spacer()
            }

            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.green)
                Text("Your order has been placed successfully!")
                    .foregroundColor(.white)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                Button(action: { currentScreen = .home }) {
                    Text("RETURN TO HOME")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.white, lineWidth: 1)
                        )
                        .padding(.horizontal)
                }
                .padding(.bottom, 24)
            }
        }
    }
}
