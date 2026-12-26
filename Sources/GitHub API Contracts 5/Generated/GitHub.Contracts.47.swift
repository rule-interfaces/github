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
import JSON

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compare: Compare.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                basehead: Swift.String,
                _ query: GitHubContracts5.Repos.Compare.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Compare.Reply.GetHeaders, GitHub.CommitComparison>
        }
    }
}

extension GitHubContracts5.Repos.Compare: HTTP.Interface {}

extension GitHubContracts5.Repos.Compare.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "compare"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts5.Repos.Compare.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Compare.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.CommitComparison.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Compare.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.CommitComparison.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Compare {
    public enum Request {}
}

extension GitHubContracts5.Repos.Compare.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts5.Repos.Compare {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Compare.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Compare.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Compare.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
