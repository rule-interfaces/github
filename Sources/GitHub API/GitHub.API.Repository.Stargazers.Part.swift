public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Repository.Stargazers {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Stargazers.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Repository.Stargazers

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Repository.Stargazers> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "stargazers"
            HTTP.Query.Field<GitHub.API.Page.Size>.Optional("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>.Optional("page")
        }
        .map(
            to: { parts in
                GitHub.API.Repository.Stargazers(
                    owner: .init(parts.first.first.owner.underlying),
                    repository: parts.first.first.name,
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { stargazers in
                Pair(Pair(GitHub.API.Repository.Slug(owner: stargazers.owner, name: stargazers.repository), stargazers.size), stargazers.page)
            }
        )
    }
}

extension GitHub.API.Repository.Stargazers: GitHub.API.Paged {
    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(owner: owner, repository: repository, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Repository.Stargazers.Part: Swift.Hashable {}
