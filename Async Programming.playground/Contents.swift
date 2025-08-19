//: # Swift Concurrency Playground
//: A quick tour of asynchronous programming techniques in Swift 🚀

import Foundation

// ============================================================
// MARK: - 1. Grand Central Dispatch (GCD)
// ============================================================
//
// Low-level API for running tasks asynchronously.
// Uses DispatchQueue to manage concurrent or serial execution.
//

// Example: Background work + UI update
DispatchQueue.global().async {
    print("Running heavy task on background thread")
    
    // Simulate work
    sleep(2)
    
    DispatchQueue.main.async {
        print("Update UI on main thread")
    }
}

// ============================================================
// MARK: - 2. OperationQueue
// ============================================================
//
// Higher-level abstraction than GCD. Supports:
// - Cancellation
// - Pause/resume
// - Dependencies between operations
//

class DownloadOperation: Operation {
    override func main() {
        if isCancelled { return }
        print("Download started")
    }
}

let queue = OperationQueue()
let downloadOp = DownloadOperation()
queue.addOperation(downloadOp)


// ============================================================
// MARK: - 3. async/await (Swift 5.5+)
// ============================================================
//
// Makes async code look like sync code → much better readability.
//

func fetchUserData() async -> String {
    print("Fetching user data…")
    try? await Task.sleep(nanoseconds: 1_000_000_000)
    return "User: John"
}

// Usage
Task {
    let user = await fetchUserData()
    print("Got it → \(user)")
}


// ============================================================
// MARK: - 4. Structured Concurrency
// ============================================================
//
// Run multiple async tasks in parallel with `async let` or `TaskGroup`.
//

func fetchPosts() async -> String {
    try? await Task.sleep(nanoseconds: 1_000_000_000)
    return "Posts"
}

func fetchComments() async -> String {
    try? await Task.sleep(nanoseconds: 1_000_000_000)
    return "Comments"
}

Task {
    async let posts = fetchPosts()
    async let comments = fetchComments()
    
    let results = await [posts, comments]
    print("Results → \(results)")
}


// ============================================================
// MARK: - 5. Actors (Swift Concurrency)
// ============================================================
//
// Actors are reference types that protect their data with thread safety.
// Best when multiple tasks access shared mutable state.
//

actor Counter {
    private var value = 0
    
    func increment() {
        value += 1
    }
    
    func getValue() -> Int {
        value
    }
}

let counter = Counter()

Task {
    await counter.increment()
    let value = await counter.getValue()
    print("Counter value → \(value)")
}

