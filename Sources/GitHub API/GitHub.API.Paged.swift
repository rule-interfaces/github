extension GitHub.API {
    public protocol Paged: Hashable, Sendable {
        static var member: String? { get }

        func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self
    }
}

extension GitHub.API.Paged {
    public static var member: String? { nil }
}
