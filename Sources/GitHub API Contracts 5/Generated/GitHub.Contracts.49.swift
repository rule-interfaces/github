import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contributors: Contributors.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Contributors.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Contributors.Reply.ListHeaders, [GitHub.Contributor]?>
        }
    }
}

extension GitHubContracts5.Repos.Contributors: HTTP.Interface {}

extension GitHubContracts5.Repos.Contributors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "contributors"
        HTTP.Query.form(GitHubContracts5.Repos.Contributors.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Contributors.Reply.ListHeaders>, HTTP.Reply.Optional<HTTP.Reply.JSON<[GitHub.Contributor].Codec>>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Contributors.Reply.ListHeaders.self), HTTP.Reply.Optional(HTTP.Reply.JSON([GitHub.Contributor].coder))),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.Contributors {
    public enum Request {}
}

extension GitHubContracts5.Repos.Contributors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var anon: Swift.String?
        public var perPage: Int64?
        public var page: Int64?

        public init(anon: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.anon = anon
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Contributors {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Contributors.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Contributors.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Contributors.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
