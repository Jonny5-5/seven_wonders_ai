class Deck {
    let ageOneCards: [BaseCard]
    let ageTwoCards: [BaseCard]
    let ageThreeCards: [BaseCard]

    init(ageOneCards: [BaseCard], ageTwoCards: [BaseCard], ageThreeCards: [BaseCard]) {
        self.ageOneCards = ageOneCards
        self.ageTwoCards = ageTwoCards
        self.ageThreeCards = ageThreeCards
    }
}
