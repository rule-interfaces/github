public import JSON

extension GitHub.GraphQL {
    public protocol Queried: JSON.Coded, Hashable, Sendable {
        static var query: String { get }
    }
}
