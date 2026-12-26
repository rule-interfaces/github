import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts6.Repos.Issues.Dependencies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BlockedBy: BlockedBy.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.ListHeaders, [GitHub.Issue]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.CreateHeaders, GitHub.Issue>
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64, issueId: Int64) async throws(GitHub.Failure) -> GitHub.Issue
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "dependencies/blocked_by"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Issue].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Issue].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "dependencies/blocked_by"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Issue.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Issue.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "dependencies/blocked_by"
        \.issueId
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var issueId: Int64

        public init(issueId: Int64) {
            self.issueId = issueId
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Dependencies.BlockedBy.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
