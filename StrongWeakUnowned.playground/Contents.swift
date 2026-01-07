import UIKit

// Strong Reference
class Engine {
    deinit {
        print("Engine deinitialized")
    }
}

class Car {
    var engine = Engine() // strong reference by default
    
    deinit {
        print("Car deinitialized")
    }
}
var car: Car? = Car()
car = nil



// Weak Reference
protocol ManagerDelegate: AnyObject {
    func didUpdateData()
}

class Manager {
    weak var delegate: ManagerDelegate?
    // Mark:- Manager should NOT own ViewController that's why weak reference
}

class ViewController: ManagerDelegate {
    let manager = Manager()

    init() {
        manager.delegate = self
    }

    func didUpdateData() {
        print("Data updated")
    }

    deinit {
        print("ViewController deinit")
    }
}

var vc: ViewController? = ViewController()
vc = nil


// Unowned Reference

class Parent {
    lazy var child: Child = Child(parent: self)

    init() {
        print("Parent init")
    }

    deinit {
        print("Parent deinit")
    }
}

class Child {
    unowned let parent: Parent  // Parent always outlives Child so we use unowned

    init(parent: Parent) {
        self.parent = parent
        print("Child init")
    }

    deinit {
        print("Child deinit")
    }
}

var parent: Parent? = Parent()
parent = nil



                                            
