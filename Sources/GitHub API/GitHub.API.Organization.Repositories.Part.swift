public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Organization.Repositories {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Organization.Repositories.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Organization.Repositories

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Organization.Repositories> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            "orgs"
            GitHub.API.Routing.name()
            "repos"
            HTTP.Query.Field<GitHub.API.Organization.Selection>("type")
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Organization.Repositories(
                    organization: .init(parts.first.first.first),
                    type: parts.first.first.second,
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { repositories in
                Pair(Pair(Pair(repositories.organization.underlying, repositories.type), repositories.size), repositories.page)
            }
        )
    }
}

extension GitHub.API.Organization.Repositories: GitHub.API.Paged {
    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(organization: organization, type: type, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Organization.Repositories.Part: Swift.Hashable {}
