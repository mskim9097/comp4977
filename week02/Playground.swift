import Playgrounds

#Playground {
    // Week 2 - Closure

    //struct Movie {
    //    var title: String
    //    var director: String
    //    var rating: String
    //    var year: Int
    //}
    //
    //let speed = Movie.init(title: "Speed", director: "Jane Bond", rating: "R", year: 1994)
    //let jaws = Movie.init(title: "Jaws", director: "Steven Spielberg", rating: "PG", year: 1975)
    //let rambo = Movie.init(title: "Rambo", director: "Sylvester Stallone", rating: "R", year: 2008)
    //let tarzan = Movie.init(title: "Tarzan", director: "Chris Buck & Kevin Lima", rating: "G", year: 1999)
    //let gandhi = Movie.init(title: "Gandhi", director: "Richard Attenborough", rating: "PG", year: 1982)
    //
    //let movies = [speed, jaws, rambo, tarzan, gandhi]
    //
    //// a function is a closure
    //
    //
    //
    //
    //let sortByYear = movies.sorted { return $0.year <= $1.year }
    ////print(sortByYear)
    //
    //let sortByTitle = movies.sorted { return $0.title.lowercased() <= $1.title.lowercased() }
    ////print(sortByTitle)
    //
    //let moviesBefore2000 = movies.filter { $0.year < 2000 }
    //print(moviesBefore2000)

    //------------------------------------------------------------

    // Week 2 - Enum

    //enum MediaType: String {
    //    case book = "Tarzan in Africa"
    //    case video = "The Adventures of Moby Dick"
    //    case audio = "Lecture by Mark Carney"
    //    case game = "Candy Crush"
    //}
    //
    //var itemType: MediaType
    //itemType = .audio
    //
    //print(itemType.rawValue)
    //
    //enum Temperature {
    //    case celcius(Int)
    //    case farenheit(Int)
    //    case kelvin(Int)
    //    case description(String)
    //}
    //
    //var c: Temperature = .celcius(0)
    //var f: Temperature = .farenheit(32)
    //var k: Temperature = .kelvin(-287)
    //var d: Temperature = .description("Freezing Point")

    //------------------------------------------------------------

    // Week 2 - Struct

    //struct Movie {
    //    var title: String
    //    var director: String
    //    var year: Int
    //    var genre: String
    //
    //    func summary() -> String {
    //        return "\(title) was made in \(year)."
    //    }
    //}
    //
    //var movie = Movie(title: "Sound of Music", director: "Robert wise", year: 1965, genre: "Family")
    //
    //print(movie.summary())

    //------------------------------------------------------------

    // Week 2 - Tuple

    //var country = "India"
    //var capital = "New Delhi"
    //var gov = "Parliament"
    //
    //var india = (country, capital, gov)
    //
    //print(india.2)

    //func myCountry() -> (country: String, capital: String, gov: String) {
    //    return ("Korea", "Seoul", "Republic")
    //}
    //
    //let korea = myCountry()
    //print(korea.0)
    //
    //let (c, k, g) = myCountry()
    //print("\(c)\t\(k)\t\(g)")

    //------------------------------------------------------------

    // Week 2 - Dictionary

    //var countryCodes: [String: String] = [
    //    "ARG": "Argentina",
    //    "BHS": "Bahamas",
    //    "BRA": "Brazil",
    //    "CHN": "China",
    //    "EGY": "Egypt",
    //    "FRA": "France",
    //    "GRC": "Greece",
    //]
    //
    //for (key, value) in countryCodes {
    //    print("Item with key \(key) and value \(value)")
    //}
    //
    //for (code, country) in countryCodes {
    //    print("Item with key \(code) and value \(country)")
    //}

    //------------------------------------------------------------

    // Week 2 - Classes n objects

    //struct Person {
    //    var fn: String
    //    var mn: String?
    //    var ln: String
    //    var gender: Character?
    //
    //    // initializer
    //    init() {
    //        self.fn = ""
    //        self.ln = ""
    //    }
    //
    //    init(gender: Character) {
    //        self.fn = ""
    //        self.ln = ""
    //        self.gender = gender
    //    }
    //
    //    // methods
    //    func getDetails() -> String {
    //        var msg = "\(self.fn) \(self.ln)"
    //
    //        if self.gender != nil && self.gender!.uppercased() == "M" {
    //            msg += " gender is a male"
    //        } else if self.gender != nil && self.gender!.uppercased() == "F" {
    //            msg += " gender is a female"
    //        }
    //
    //        return msg
    //    }
    //}
    //
    //var p = Person(gender: "M")
    //
    //p.fn = "James"
    //p.ln = "Jones"
    //
    //print(p.getDetails())

    //------------------------------------------------------------

    // Week 2 - String is a struct

    //var str1 = "This is some text"
    //var str2 = str1
    //
    //str2 += " with more stuff added to it"
    //
    //print(str1)
    //print(str2)
    //
    //class Message {
    //    var text: String = "This is some text"
    //}
    //
    //var msg1 = Message()
    //print(msg1.text)
    //
    //var msg2 = msg1
    //msg2.text += " with more stuff"
    //
    //if msg1 === msg2 {
    //    print("Yes - they are both the same")
    //}

    //------------------------------------------------------------

    // Week 2 - Inheritance

    //class Person {
    //    var fn: String
    //    var mn: String?
    //    var ln: String
    //    var gender: Character?
    //
    //    init() {
    //        fn = ""
    //        ln = ""
    //    }
    //
    //    init(fn: String? = "James", ln: String? = "Last") {
    //        self.fn = fn!
    //        self.ln = ln!
    //    }
    //
    //    convenience init(gender: Character) {
    //        self.init()
    //        self.gender = gender
    //    }
    //
    //    func getDetails() ->String {
    //        return "\(fn) \(ln)"
    //    }
    //}
    //
    //final class Employee: Person {
    //    var dept: String
    //
    //    override init() {
    //        dept = "Human Resources"
    //        super.init()
    //    }
    //
    //    func work() -> String {
    //        return getDetails() + ", is employed in the \(dept) department"
    //    }
    //}
    //
    //
    //var p = Person(gender: "F")
    //p.fn = "Judy"
    //p.ln = "Smith"
    //print(p.getDetails())
    //
    //var e = Employee()
    //e.fn = "Tom"
    //e.ln = "Cook"
    //print(e.getDetails())
    //print(e.work())

    //------------------------------------------------------------

    // Week 2 - Extending the String struct

    // Adding functionality with extensions
    // Here is a String extension that removes spaces
    //extension String {
    //    func removeSpaces() -> String {
    //        let filteredCharacters = self.filter{$0 != " "}
    //        return filteredCharacters
    //    }
    //
    //}
    //
    //let bc = "British Columbia is a great place to live."
    //print(bc.removeSpaces())

    //------------------------------------------------------------

    // Week 2 - Properties

    //class Person {
    //    var firstName: String
    //    var middleName: String?
    //    var lastName: String
    //    var gender: Character?
    //
    //    // computed property
    //    var fullName : String {
    //        get { return "\(firstName) \(lastName)" }
    //    }
    //
    //    init() {
    //        self.firstName = ""
    //        self.lastName = ""
    //    }
    //
    //    func getDetails() -> String {
    //        return "\(self.firstName) \(self.lastName)"
    //    }
    //}
    //
    //var p = Person()
    //p.firstName = "Fred"
    //p.lastName = "Smith"
    //print(p.fullName)

    //------------------------------------------------------------

    // Week 2 - Protocol

//    struct Rectangle : CustomStringConvertible {
//        var length: Int
//        var width: Int
//        
//        var description: String {
//            return "Rectangle with width = \(self.width) and length = \(self.length)"
//        }
//    }
//
//    var r = Rectangle(length: 12, width: 5)
//
//    print(r)

    //------------------------------------------------------------

    
    
    // Week 2 - Protocol
    
//    protocol Animal {
//        func say() -> String
//    }
//
//    struct Dog: Animal {
//        func say() -> String {
//            return "Wooof"
//        }
//    }
//
//    struct Cat: Animal { // Cat is adopting protocal Animal
//        func say() -> String { // Cat is conforming to the Animal Protocol
//            return "Meaaaaw"
//        }
//    }
//    
//    var d = Dog()
//    print(d.say())
//    
//    var c = Cat()
//    print(Cat().say())
    
    //------------------------------------------------------------
    
    // Week 2 - Error Protocol
    
//    enum ServerError: Error {
//        case noConnection
//        case serverNotFound
//        case authenticationRefused
//        case unknownError
//    }
//
//    func checkStatus(errorCode: Int) throws -> String {
//        switch errorCode {
//          case 1:
//            print("You have no connection")
//            throw ServerError.noConnection
//          case 2:
//            print("Server not found")
//            throw ServerError.serverNotFound
//          case 3:
//            print("Authentication failed")
//            throw ServerError.authenticationRefused
//          default:
//            print("Error - please try again")
//            throw ServerError.unknownError
//        }
//    }
//    
//    // handle it
//    do {
//        let result = try checkStatus(errorCode: 1)
//        print(result)
//    } catch {
//        print("The problem is: \(error) ")
//    }
    
    
    //------------------------------------------------------------
    
    // Week 2 - Guard ... else
    
//    func greet(name: String?) {
//        guard let unwrapped = name else {
//            print("Missing name value")
//            return
//        }
//        print(unwrapped)
//    }
//    
//    for i in 1...20 {
//        guard i.isMultiple(of: 2) else {
//            print(i)
//            continue
//        }
//    }
//    
//    greet(name: "Jamie Fox")
    
    //------------------------------------------------------------
    
    // Week 2 - defer
    
//    func greet() {
//        // cleanup
//        defer {
//            print("SOMETHING")
//        }
//        print("11111")
//        print("22222")
//        print("33333")
//        print("44444")
//    }
//    
//    greet()
    
    //------------------------------------------------------------
    
}

