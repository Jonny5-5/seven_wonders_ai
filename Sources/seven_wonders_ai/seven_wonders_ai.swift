// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct seven_wonders_ai {
    static func main() {

        let handOne = [
            ResourceCard(name: "Lumber Yard", age: .One, type: .Wood),
            ResourceCard(name: "Lumber Yard", age: .One, type: .Wood),
            ResourceCard(name: "Lumber Yard", age: .One, type: .Wood),
        ]

        let handTwo = [
            ResourceCard(name: "Clay Pit", age: .One, type: .Clay),
            ResourceCard(name: "Clay Pit", age: .One, type: .Clay),
            ResourceCard(name: "Clay Pit", age: .One, type: .Clay),
        ]

        let handThree = [
            ResourceCard(name: "Stone Mine", age: .One, type: .Stone),
            ResourceCard(name: "Stone Mine", age: .One, type: .Stone),
            ResourceCard(name: "Stone Mine", age: .One, type: .Stone),
        ]

        let game = Game(
            players: [
                Player(name: "Bob", order: 2, hand: handTwo, playedCards: []),
                Player(name: "Alice", order: 1, hand: handOne, playedCards: []),
                Player(name: "Charlie", order: 3, hand: handThree, playedCards: []),
            ]
        )

        game.playGame()

        print("Hello, world!")
    }
}
