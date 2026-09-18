import Foundation

class Student: CustomStringConvertible {
    let studentId: Int
    let firstName: String
    let lastName: String
    let school: String

    init(studentId: Int, firstName: String, lastName: String, school: String) {
        self.studentId = studentId
        self.firstName = firstName
        self.lastName = lastName
        self.school = school
    }

    var description: String {
        "ID: \(studentId)\tName: \(firstName) \(lastName)\tSchool: \(school)"
    }
}

let students: [Student] = [
    Student(studentId: 801, firstName: "Dan",      lastName: "Ashton",   school: "Medicine"),
    Student(studentId: 101, firstName: "Thomas",   lastName: "Maxwell",  school: "Science"),
    Student(studentId: 678, firstName: "Zoe",      lastName: "Conway",   school: "Business"),
    Student(studentId: 213, firstName: "Ann",      lastName: "Faith",    school: "Mining"),
    Student(studentId: 582, firstName: "Benjamin", lastName: "Raymond",  school: "Mining"),
    Student(studentId: 720, firstName: "Samuel",   lastName: "Williams", school: "Mining"),
    Student(studentId: 371, firstName: "Joseph",   lastName: "Sun",      school: "Nursing"),
    Student(studentId: 962, firstName: "Patrick",  lastName: "Lee",      school: "Computing"),
    Student(studentId: 454, firstName: "Sue",      lastName: "Smith",    school: "Computing"),
    Student(studentId: 283, firstName: "Timmy",    lastName: "Anderson", school: "Medicine"),
]


func printStudents(_ list: [Student]) {
    for student in list {
        print(student)
    }
}

func printMenu() {
    print("""

    ==================================================
     Student Records Menu (class version)
    ==================================================
     1) Sort by Student ID (ascending)
     2) Sort by First Name
     3) Sort by Last Name
     4) Sort by Student ID (descending)
     5) Group by School
     6) Sort by First Name length (shortest -> longest)
     Q) Quit
    ==================================================
    Enter your choice:
    """, terminator: "")
}

func runMenu() {
    while true {
        printMenu()
        guard let input = readLine()?.trimmingCharacters(in: .whitespaces) else { continue }

        switch input.lowercased() {
        case "1":
            print("\n--- Students sorted by Student ID (ascending) ---")
            printStudents(students.sorted { $0.studentId < $1.studentId })

        case "2":
            print("\n--- Students sorted by First Name ---")
            printStudents(students.sorted { $0.firstName < $1.firstName })

        case "3":
            print("\n--- Students sorted by Last Name ---")
            printStudents(students.sorted { $0.lastName < $1.lastName })

        case "4":
            print("\n--- Students sorted by Student ID (descending) ---")
            printStudents(students.sorted { $0.studentId > $1.studentId })

        case "5":
            print("\n--- Students grouped by School ---")
            let schools = Set(students.map { $0.school }).sorted()
            for school in schools {
                print("\nSchool: \(school)")
                printStudents(students.filter { $0.school == school })
            }

        case "6":
            print("\n--- Students sorted by First Name length (shortest -> longest) ---")
            printStudents(students.sorted { $0.firstName.count < $1.firstName.count })

        case "q":
            print("Goodbye!")
            return

        default:
            print("Invalid option. Please try again.")
        }
    }
}

runMenu()
