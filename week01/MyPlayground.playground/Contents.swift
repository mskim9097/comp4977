func showMessage(firstName: String, lastName: String, profession: String) -> String
{
    let message = "\(firstName) \(lastName) is a \(profession)"
    return message
}

let msg = showMessage(firstName: "Johns", lastName: "Fred", profession: "Artist")
print(msg)
