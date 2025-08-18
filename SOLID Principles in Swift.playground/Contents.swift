import Foundation

//: # SOLID Principles in Swift
//: A practical demonstration of the 5 SOLID principles with examples.
//: Each section includes a "bad" (violating) and "good" (adhering) example.

// MARK: - 1. Single Responsibility Principle (SRP)
/*
 A class should have only one reason to change.
 In other words, it should do one thing only.
 */

// ❌ Bad Example: User class handling both data & persistence
class UserBad {
    var name: String
    init(name: String) { self.name = name }
    
    func saveToDatabase() {
        print("Saving \(name) to database...")
    }
}

// ✅ Good Example: Separation of concerns
class User {
    var name: String
    init(name: String) { self.name = name }
}

class UserRepository {
    func save(user: User) {
        print("Saving \(user.name) to database...")
    }
}

// Usage
let user = User(name: "Alice")
UserRepository().save(user: user)


// MARK: - 2. Open/Closed Principle (OCP)
/*
 Classes should be open for extension but closed for modification.
 */

// ❌ Bad Example: ShapeDrawer needs modification for each new shape
class ShapeDrawerBad {
    func drawCircle() { print("◯") }
    func drawSquare() { print("⬛") }
}

// ✅ Good Example: Use polymorphism
protocol Shape {
    func draw()
}

class Circle: Shape {
    func draw() { print("◯") }
}

class Square: Shape {
    func draw() { print("⬛") }
}

class ShapeDrawer {
    func drawShape(_ shape: Shape) {
        shape.draw()
    }
}

// Usage
let drawer = ShapeDrawer()
drawer.drawShape(Circle())
drawer.drawShape(Square())


// MARK: - 3. Liskov Substitution Principle (LSP)
/*
 Subtypes must be substitutable for their base types without breaking functionality.
 */

// ❌ Bad Example: Penguin breaks "fly" expectation
class BirdBad {
    func fly() { print("Flying...") }
}

class PenguinBad: BirdBad {
    override func fly() { fatalError("Penguins can't fly!") }
}

// ✅ Good Example: Separate behaviors
protocol Bird {
    func eat()
}

protocol Flyable {
    func fly()
}

class Sparrow: Bird, Flyable {
    func eat() { print("Sparrow eats") }
    func fly() { print("Sparrow flies") }
}

class Penguin: Bird {
    func eat() { print("Penguin eats") }
}


// MARK: - 4. Interface Segregation Principle (ISP)
/*
 Clients should not be forced to depend on methods they do not use.
 */

// ❌ Bad Example: Fat protocol
protocol MachineBad {
    func printDoc()
    func scanDoc()
    func faxDoc()
}

class OldPrinter: MachineBad {
    func printDoc() { print("Printing...") }
    func scanDoc() { fatalError("Not supported") }
    func faxDoc() { fatalError("Not supported") }
}

// ✅ Good Example: Smaller protocols
protocol Printer {
    func printDoc()
}

protocol Scanner {
    func scanDoc()
}

class SimplePrinter: Printer {
    func printDoc() { print("Printing...") }
}

class MultiFunctionPrinter: Printer, Scanner {
    func printDoc() { print("Printing...") }
    func scanDoc() { print("Scanning...") }
}


// MARK: - 5. Dependency Inversion Principle (DIP)
/*
 High-level modules should not depend on low-level modules.
 Both should depend on abstractions.
 */

// ❌ Bad Example: EmailService is tightly coupled to Gmail
class GmailService {
    func sendEmail() { print("Sending via Gmail") }
}

class NotificationBad {
    let gmail = GmailService()
    func notify() { gmail.sendEmail() }
}

// ✅ Good Example: Depend on abstraction
protocol EmailService {
    func sendEmail()
}

class Gmail: EmailService {
    func sendEmail() { print("Sending via Gmail") }
}

class Outlook: EmailService {
    func sendEmail() { print("Sending via Outlook") }
}

class Notification {
    private let service: EmailService
    init(service: EmailService) {
        self.service = service
    }
    
    func notify() {
        service.sendEmail()
    }
}

// Usage
let notification = Notification(service: Gmail())
notification.notify()

