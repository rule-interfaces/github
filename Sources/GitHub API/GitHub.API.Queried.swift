public import JSON

extension GitHub.API {
    public protocol Queried: JSON.Coded, Hashable, Sendable {
        static var query: String { get }
    }
}
