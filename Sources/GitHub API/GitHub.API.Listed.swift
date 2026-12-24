public import JSON

extension GitHub.API {
    public protocol Listed: JSON.Coded, Hashable, Sendable {}
}
