@testable import Clicker
import Testing

class ModelDelegate: CounterDelegate {
    var countCopy: Int = 0
    
    func counterDidChange(_ counter: Counter) {
        countCopy = counter.count
    }
}

@MainActor @Test func delegateTest() {
    let model = Counter()
    let delegate = ModelDelegate()
    model.delegate = delegate
        
    model.up()
    model.toggleStride()
    model.up()
        
    #expect(delegate.countCopy == 11)
        
    model.down()
    model.down()
        
    #expect(delegate.countCopy == 0)
}
