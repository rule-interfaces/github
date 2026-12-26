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

extension GitHubContracts6.Repos.Milestones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                milestoneNumber: Int64,
                _ query: GitHubContracts6.Repos.Milestones.Labels.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders, [GitHub.Label]>
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Labels: HTTP.Interface {}

extension GitHubContracts6.Repos.Milestones.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "milestones"
        \.milestoneNumber
        "labels"
        HTTP.Query.form(GitHubContracts6.Repos.Milestones.Labels.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Label].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Label].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Milestones.Labels {
    public enum Request {}
}

extension GitHubContracts6.Repos.Milestones.Labels.Request {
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

extension GitHubContracts6.Repos.Milestones.Labels {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Milestones.Labels.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
