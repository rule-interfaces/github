public import JSON

extension GitHub {
    public protocol Listed: JSON.Coded, Hashable, Sendable {}
}
