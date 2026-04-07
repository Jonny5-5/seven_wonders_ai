class Game {
    var players: [Player]
    var currentAge: Age = Age.One

    init(players: [Player]) {
        self.players = players.sorted { $0.order < $1.order }
    }

    func playTurn() {
        // TODO: select a card for the player to play

        // Play the cards
        for i in 0..<players.count {
            if let card = players[i].hand.first {
                players[i].hand.removeFirst()
                players[i].playedCards.append(card)
            }
        }

        let allHands = players.map { $0.hand }
        for i in 0..<players.count {
            let direction = (currentAge == .Two) ? -1 : 1
            let nextHandIndex = (i + direction + players.count) % players.count
            players[i].hand = allHands[nextHandIndex]
        }
    }

    func playGame() {
        if players.count < 2 {
            print("You need at least 2 players!")
        }

        while players.first!.hand.count > 1 {
            playTurn()
        }

        for player in players {
            print("\(player.name) has played the following cards:")
            for card in player.playedCards {
                print("- \(card.name)")
            }
        }

        print("Game over!")
    }

}
