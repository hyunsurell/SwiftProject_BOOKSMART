import Foundation

struct Book: Identifiable, Equatable {
    var id = UUID()
    let image: String
    let title: String
    let author: String
    let price: Double
    var quantity: Int
    var isSelected: Bool

    init(id: UUID = UUID(),
         image: String,
         title: String,
         author: String,
         price: Double,
         quantity: Int = 1,
         isSelected: Bool = false)
    {
        self.id = id
        self.image = image
        self.title = title
        self.author = author
        self.price = price
        self.quantity = quantity
        self.isSelected = isSelected
    }
}
