public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.Installation.Repositories {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.Installation.Repositories.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.Installation.Repositories

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.Installation.Repositories> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            "installation/repositories"
            HTTP.Query.Field<GitHub.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.Page.Number>("page")
        }
        .map(
            to: { parts in GitHub.Installation.Repositories(page: parts.second, size: parts.first) },
            from: { repositories in Pair(repositories.size, repositories.page) }
        )
    }
}

extension GitHub.Installation.Repositories: GitHub.Paged {
    public static var member: String? { "repositories" }

    public func page(_ number: GitHub.Page.Number, size: GitHub.Page.Size?) -> Self {
        Self(page: number, size: size ?? self.size)
    }
}

extension GitHub.Installation.Repositories.Part: Swift.Hashable {}
