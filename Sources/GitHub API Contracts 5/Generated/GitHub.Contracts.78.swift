import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forks: Forks.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Forks.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Forks.Reply.ListHeaders, [GitHub.MinimalRepository]>
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts5.Repos.Forks.Request.Create) async throws(GitHub.Failure) -> GitHub.FullRepository
        }
    }
}

extension GitHubContracts5.Repos.Forks: HTTP.Interface {}

extension GitHubContracts5.Repos.Forks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "forks"
        HTTP.Query.form(GitHubContracts5.Repos.Forks.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Forks.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Forks.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Forks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "forks"
        HTTP.Body.json(GitHubContracts5.Repos.Forks.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.Forks {
    public enum Request {}
}

extension GitHubContracts5.Repos.Forks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts5.Repos.Forks.Request.ListQuery.Sort?
        public var perPage: Int64?
        public var page: Int64?

        public init(sort: GitHubContracts5.Repos.Forks.Request.ListQuery.Sort? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.sort = sort
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Forks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organization: Swift.String?
        public var name: Swift.String?
        public var defaultBranchOnly: Bool?

        public init(organization: Swift.String? = nil, name: Swift.String? = nil, defaultBranchOnly: Bool? = nil) {
            self.organization = organization
            self.name = name
            self.defaultBranchOnly = defaultBranchOnly
        }
    }
}

extension GitHubContracts5.Repos.Forks {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Forks.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Forks.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Forks.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case newest
        case oldest
        case stargazers
        case watchers
    }
}

extension GitHubContracts5.Repos.Forks.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Forks.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
