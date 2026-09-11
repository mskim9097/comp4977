let zodiac: [String] = [
    "Monkey",
    "Rooster",
    "Dog",
    "Pig",
    "Rat",
    "Ox",
    "Tiger",
    "Rabbit",
    "Dragon",
    "Snake",
    "Horse",
    "Goat"
]


func animal(_ year: Int) -> String {
    return zodiac[year % 12]
}

while true {
    print("Enter a year (or 'quit' to exit): ", terminator: "")

    guard let input = readLine() else {
        break
    }

    if input.lowercased() == "quit" {
        print("Goodbye!")
        break
    }

    if let year = Int(input), year > 0 {
        print(animal(year))
    } else {
        print("Invalid input. Please enter a whole number year or 'quit'.")
    }
}
