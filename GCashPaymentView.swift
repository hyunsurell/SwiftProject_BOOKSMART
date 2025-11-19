import SwiftUI

struct GCashPaymentView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel
    @Binding var selectedBooks: [Book]

    @State private var mobileNumber: String = ""
    @State private var pin: String = ""
    @State private var amount: String = ""

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 7/255, green: 0/255, blue: 64/255),
                    Color(red: 10/255, green: 0/255, blue: 96/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: {
                        dismiss()
                        DispatchQueue.main.async {
                            currentScreen = .checkout(selectedBooks: selectedBooks)
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                    Text("ONLINE PAYMENT")
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .bold))
                    Spacer()
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)

                Spacer().frame(height: 20)

                VStack(spacing: 25) {

                    // Pay With GCASH
                    VStack(spacing: 6) {
                        Text("Pay With")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .medium))

                        Image("gcash-logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 180)
                    }
                    .padding(.top, 20)

                    // Mobile Number Field
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Mobile Number:")
                            .foregroundColor(.white)
                            .font(.system(size: 14, weight: .semibold))

                        TextField("", text: $mobileNumber)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                            .foregroundColor(.white)
                            .keyboardType(.numberPad)
                    }
                    .padding(.horizontal, 25)

                    // PIN Field
                    VStack(alignment: .leading, spacing: 5) {
                        Text("PIN:")
                            .foregroundColor(.white)
                            .font(.system(size: 14, weight: .semibold))

                        SecureField("", text: $pin)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 25)

                    // Amount Field
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Amount:")
                            .foregroundColor(.white)
                            .font(.system(size: 14, weight: .semibold))

                        TextField("", text: $amount)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                            .foregroundColor(.white)
                            .keyboardType(.decimalPad)
                    }
                    .padding(.horizontal, 25)

                    // Submit Button
                    Button(action: {
                        DispatchQueue.main.async {
                            currentScreen = .submit(purchasedBooks: selectedBooks)
                        }
                    }) {
                        Text("SUBMIT")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .padding(.vertical, 12)
                            .padding(.horizontal, 50)
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color.white, lineWidth: 1.5)
                            )
                    }
                    .padding(.top, 15)
                    .padding(.bottom, 25)



                }
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.25), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}
