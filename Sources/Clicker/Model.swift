/// Implemented by whoever wants to know when the model changes.
@MainActor
protocol CounterDelegate: AnyObject {
    func counterDidChange(_ counter: Counter)
}

/// The model: pure state and rules. It knows nothing about windows or the web.
@MainActor
final class Counter {
    private(set) var count = 0
    private(set) var stride = 1

    weak var delegate: CounterDelegate?

    func up() {
        count += stride
        delegate?.counterDidChange(self)
    }

    func down() {
        count = max(0, count - stride)
        delegate?.counterDidChange(self)
    }

    func toggleStride() {
        stride = stride == 1 ? 10 : 1
        delegate?.counterDidChange(self)
    }
}
