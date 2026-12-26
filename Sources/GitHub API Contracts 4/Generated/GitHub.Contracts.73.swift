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

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            var protection: GitHubContracts4.Repos.Branches.Protection { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Branches.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Branches.Reply.ListHeaders, [GitHub.ShortBranch]>
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.BranchWithProtection
            func rename(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Request.Rename
            ) async throws(GitHub.Failure) -> GitHub.BranchWithProtection
        }
    }
}

extension GitHubContracts4.Repos.Branches: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Query.form(GitHubContracts4.Repos.Branches.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Branches.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.ShortBranch].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Branches.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.ShortBranch].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Branches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>()
    }
}

extension GitHubContracts4.Repos.Branches.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "rename"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Request.Rename.self)
    }
}

extension GitHubContracts4.Repos.Branches {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var protected: Bool?
        public var perPage: Int64?
        public var page: Int64?

        public init(protected: Bool? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.protected = protected
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts4.Repos.Branches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var newName: Swift.String

        public init(newName: Swift.String) {
            self.newName = newName
        }
    }
}

extension GitHubContracts4.Repos.Branches {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Branches.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Branches.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Branches.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
