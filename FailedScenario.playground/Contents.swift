import UIKit


// Missing weak reference - memory leak

class ViewController {
    var viewModel: ViewModel?    // strong reference

    deinit {
        print("ViewController deinit")
    }
}

class ViewModel {
    var viewController: ViewController? // strong reference

    deinit {
        print("ViewModel deinit")
    }
}

var vc: ViewController? = ViewController()
var vm: ViewModel? = ViewModel()

vc?.viewModel = vm
vm?.viewController = vc

vc = nil
vm = nil

//Mark:- retain cycle never breaks so deinit never called and memory leaks. We can correct it by using Weak reference


// Wrong use of Unowned - Crash issue

class Owner {
    let name = "Owner"
}

class Worker {
    unowned let owner: Owner

    init(owner: Owner) {
        self.owner = owner
    }

    func work() {
        print(owner.name)
    }
}

var owner: Owner? = Owner()
let worker = Worker(owner: owner!)

owner = nil
worker.work() // CRASH

// Mark:- Here Unowned assumes that owner exists but it is already deallocated so the app will crash at this point.

