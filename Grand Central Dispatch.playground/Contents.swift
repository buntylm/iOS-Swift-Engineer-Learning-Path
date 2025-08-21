import Foundation

/*
 Grand Central Dispatch
 
 low level API that manages concurrent and serial tasks efficiently, it's build on top of thread pools, allowing you to schedule work without managing threads.
 
 Key concepts
 1. Queue - represent the execution context (serial or parallel)
 2. sync vs asycn - control the current thread wait for the execution
 3. Main queue - main thread for UI updates
 4. Global queue - system generated queue wiht QoS (proiroty level)
 5. custom queue - developer defined queues for better control
 */


let concurrentQueue = DispatchQueue(label: "concurrent", attributes: .concurrent)

let group = DispatchGroup()

concurrentQueue.async(group: group) {
    
}

