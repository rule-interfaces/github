public import JSON

extension GitHub {
    public protocol Queried: JSON.Coded, Hashable, Sendable {
        static var query: String { get }
    }
}
