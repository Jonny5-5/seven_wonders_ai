enum Resource {
    case Clay, Stone, Ore, Wood, Glass, Cloth, Papyrus
}
enum CardColor {
    case Brown, Grey, Blue, Yellow, Red, Green, Purple

    var color: String {
        switch self {
        case .Brown: return "Common Resources"
        case .Grey: return "Rare Resources"
        case .Blue: return "Victory"
        case .Yellow: return "Commercial"
        case .Red: return "Warfare"
        case .Green: return "Science"
        case .Purple: return "Guild"
        }
    }
}
enum Age {
    case One, Two, Three

    var romanNumeral: String {
        switch self {
        case .One: return "I"
        case .Two: return "II"
        case .Three: return "III"
        }
    }
}
