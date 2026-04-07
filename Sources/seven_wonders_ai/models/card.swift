protocol BaseCard {
    var name: String { get }
    var age: Age { get }
    var color: CardColor { get }
    var cost: CardCost { get }
}
struct ResourceCard: BaseCard {
    let name: String
    let age: Age
    let color: CardColor = CardColor.Brown
    let cost: CardCost = CardCost()
    let type: Resource
    let secondaryType: Resource? = nil

    // If the secondary type is the same as the primary type, then there are 2 of that resource
    // available because in age 2, there are double resources.
    var quantity: Int { return secondaryType == type && age == Age.Two ? 2 : 1 }
}
