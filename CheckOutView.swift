import SwiftUI

struct CheckOutView: View {
    @Binding var currentScreen: AuthScreen
    @ObservedObject var user: UserModel
    @Binding var selectedBooks: [Book]
    @Binding var purchasedBooks: [Book]

    @State private var selectedShipping: String = "Standard Shipping"
    @State private var selectedPayment: String = "Cash On Delivery"
    @State private var selectedVoucher: String? = nil
    @State private var showVoucherSheet = false
    @State private var availablePoints: Int = 49
    @State private var enteredPoints: String = ""
    @State private var appliedPoints: Int = 0
    @State private var goToGCashPayment = false

    // subtotal
    private var subtotal: Double {
        selectedBooks.reduce(0) { $0 + Double($1.quantity) * $1.price }
    }

    private var shippingFee: Double {
        selectedShipping == "Standard Shipping" ? 88 : 49
    }

    private var voucherDiscount: Double {
        switch selectedVoucher {
        case "FIRSTPURCHASE50": return 50
        case "FREESHIPPING99": return 99
        default: return 0
        }
    }

    private var pointsDiscount: Double {
        Double(appliedPoints)
    }

    private var total: Double {
        max(subtotal + shippingFee - voucherDiscount - pointsDiscount, 0)
    }

    var body: some View {
        NavigationStack {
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

                ScrollView(.vertical, showsIndicators: true) {
                    VStack(spacing: 24) {

                        // Header
                        HStack {
                            Button(action: { currentScreen = .cart }) {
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

                        VStack(alignment: .leading, spacing: 16) {

                            // Address Section
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: "mappin.and.ellipse")
                                    .foregroundColor(.purple)
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(user.username)
                                            .foregroundColor(.purple)
                                            .fontWeight(.semibold)
                                        Text("| \(user.mobileNumber)")
                                            .foregroundColor(.white)
                                    }
                                    Text(user.address)
                                        .font(.system(size: 13))
                                        .foregroundColor(.white)
                                }
                            }

                            Divider().background(Color.purple)

                            // shows the selected books from CartView
                            ForEach(selectedBooks) { book in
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
                                        Text(book.author)
                                            .foregroundColor(.gray)
                                        Text("₱\(book.price, specifier: "%.2f")")
                                            .foregroundColor(.yellow)
                                            .fontWeight(.bold)
                                    }
                                    Spacer()
                                    Text("x\(book.quantity)")
                                        .foregroundColor(.white)
                                }
                            }

                            Divider().background(Color.purple)

                            // Shipping Method
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Shipping Method")
                                    .font(.system(size: 16, weight: .semibold, design: .serif))
                                    .italic()
                                    .foregroundColor(.white)

                                ShippingOption(label: "Standard Shipping", price: 88, selected: $selectedShipping)
                                ShippingOption(label: "J&T Express", price: 49, selected: $selectedShipping)
                            }

                            Divider().background(Color.purple)

                            // Payment Method
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Payment Method")
                                    .font(.system(size: 16, weight: .semibold, design: .serif))
                                    .italic()
                                    .foregroundColor(.white)

                                PaymentOption(label: "Cash On Delivery", selected: $selectedPayment)
                                PaymentOption(label: "GCash", selected: $selectedPayment)
                                    .onChange(of: selectedPayment) { newValue in
                                        if newValue == "GCash" {
                                            goToGCashPayment = true
                                        }
                                    }
                            }

                            Divider().background(Color.purple)

                            // Voucher Section
                            HStack {
                                Text("Apply Voucher")
                                    .foregroundColor(.white)
                                Spacer()
                                if let selectedVoucher = selectedVoucher {
                                    Text(selectedVoucher)
                                        .foregroundColor(.purple)
                                }
                                Text(selectedVoucher != nil ? "- ₱\(Int(voucherDiscount))" : "")
                                    .foregroundColor(.red)
                                Button(action: { showVoucherSheet.toggle() }) {
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.white)
                                }
                            }

                            Divider().background(Color.purple)

                            // Points Section
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("Points (Available: \(availablePoints))")
                                        .foregroundColor(.white)
                                    Spacer()
                                    if appliedPoints > 0 {
                                        Text("- ₱\(appliedPoints)")
                                            .foregroundColor(.red)
                                    }
                                }

                                HStack {
                                    TextField("Enter points", text: $enteredPoints)
                                        .keyboardType(.numberPad)
                                        .disabled(availablePoints == 0)
                                        .padding(8)
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(8)
                                        .foregroundColor(.white)
                                        .frame(width: 120)

                                    Button(action: {
                                        if let value = Int(enteredPoints),
                                           value > 0,
                                           value <= availablePoints {
                                            appliedPoints = value
                                        }
                                    }) {
                                        Text("Apply")
                                            .foregroundColor(.white)
                                            .padding(8)
                                            .background(RoundedRectangle(cornerRadius: 8).stroke(Color.purple))
                                    }
                                    .disabled(availablePoints == 0)
                                }
                            }

                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.purple.opacity(0.5), lineWidth: 1)
                        )
                        .padding(.horizontal)

                        // Totals Section
                        VStack(alignment: .leading, spacing: 8) {
                            HStack { Text("Subtotal (\(selectedBooks.count) items):"); Spacer(); Text("₱\(subtotal, specifier: "%.2f")") }
                            HStack { Text("Shipping Fee:"); Spacer(); Text("₱\(shippingFee, specifier: "%.0f")") }
                            HStack { Text("Voucher Discount:"); Spacer(); Text("₱\(voucherDiscount, specifier: "%.0f")") }
                            HStack { Text("Points Used:"); Spacer(); Text("₱\(pointsDiscount, specifier: "%.0f")") }
                            Divider().background(Color.white.opacity(0.3))
                            HStack {
                                Text("Order Total:").fontWeight(.bold)
                                Spacer()
                                Text("₱\(total, specifier: "%.2f")")
                                    .fontWeight(.bold)
                                    .foregroundColor(Color(red: 220/255, green: 80/255, blue: 80/255))
                            }
                        }
                        .padding(.horizontal)
                        .foregroundColor(.white)
                        .padding(.top, 12)

                        // Submit Button
                        Button(action: {
                            purchasedBooks = selectedBooks
                            currentScreen = .submit(purchasedBooks: purchasedBooks)
                        }) {
                            Text("SUBMIT")
                                .font(.headline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white, lineWidth: 1)
                                )
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 24)
                    }
                }
                .padding(.top, 20)
            }
            .navigationDestination(isPresented: $goToGCashPayment) {
                GCashPaymentView(currentScreen: $currentScreen, user: user, selectedBooks: $selectedBooks)
            }
            .sheet(isPresented: $showVoucherSheet) {
                VoucherSelectionSheet(selectedVoucher: $selectedVoucher, showSheet: $showVoucherSheet)
            }
        }
    }
}

// MARK: Subviews
private struct ShippingOption: View {
    let label: String
    let price: Double
    @Binding var selected: String

    var body: some View {
        HStack {
            Button(action: { selected = label }) {
                Image(systemName: selected == label ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(.purple)
            }
            Text(label).foregroundColor(.white)
            Spacer()
            Text("₱\(Int(price))").foregroundColor(.white)
        }
    }
}

private struct PaymentOption: View {
    let label: String
    @Binding var selected: String

    var body: some View {
        HStack {
            Button(action: { selected = label }) {
                Image(systemName: selected == label ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(.purple)
            }
            Text(label).foregroundColor(.white)
            Spacer()
        }
    }
}

private struct VoucherSelectionSheet: View {
    @Binding var selectedVoucher: String?
    @Binding var showSheet: Bool

    let vouchers = [
        ("FIRSTPURCHASE50", "₱50 OFF your first purchase"),
        ("FREESHIPPING99", "₱99 OFF for free shipping")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Select a Voucher")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.top)
            ForEach(vouchers, id: \.0) { voucher in
                Button(action: {
                    selectedVoucher = voucher.0
                    showSheet = false
                }) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(voucher.0)
                                .fontWeight(.semibold)
                            Text(voucher.1)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        if selectedVoucher == voucher.0 {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.purple)
                        } else {
                            Image(systemName: "circle")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.purple))
                }
            }

            Spacer()
            Button("Close") { showSheet = false }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(RoundedRectangle(cornerRadius: 10).stroke(Color.white))
        }
        .padding()
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 24/255, green: 0/255, blue: 64/255),
                    Color(red: 15/255, green: 0/255, blue: 96/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
    }
}
