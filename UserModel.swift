import SwiftUI

final class UserModel: ObservableObject, Identifiable {
    @Published var id = UUID()
    @Published var name: String
    @Published var username: String
    @Published var birthday: String
    @Published var email: String
    @Published var password: String
    @Published var profileUIImage: UIImage?
    
    // NEW
    @Published var address: String
    @Published var mobileNumber: String

    init(
        name: String = "Thessalonica Surell",
        username: String = "nica.surell_24",
        birthday: String = "11/24/2004",
        email: String = "@nicasurell24@gmail.com",
        password: String = "Change password",
        profileUIImage: UIImage? = UIImage(named: "profile-pic"),
        address: String = "Everlasting Street, Zaballero Subdivision, South Luzon,\nLucena City, Quezon Province, Philippines",
        mobileNumber: String = "09368953221"
    ) {
        self.name = name
        self.username = username
        self.birthday = birthday
        self.email = email
        self.password = password
        self.profileUIImage = profileUIImage
        self.address = address
        self.mobileNumber = mobileNumber
    }
}
