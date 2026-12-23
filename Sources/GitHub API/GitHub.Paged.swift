extension GitHub {
    public protocol Paged: Hashable, Sendable {
        static var member: String? { get }

        func page(_ number: GitHub.Page.Number, size: GitHub.Page.Size?) -> Self
    }
}

extension GitHub.Paged {
    public static var member: String? { nil }
}
