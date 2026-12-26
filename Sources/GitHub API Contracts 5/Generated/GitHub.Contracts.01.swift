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

extension GitHubContracts5.Repos.CheckRuns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                checkRunId: Int64,
                _ query: GitHubContracts5.Repos.CheckRuns.Annotations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders, [GitHub.CheckAnnotation]>
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Annotations: HTTP.Interface {}

extension GitHubContracts5.Repos.CheckRuns.Annotations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "check-runs"
        \.checkRunId
        "annotations"
        HTTP.Query.form(GitHubContracts5.Repos.CheckRuns.Annotations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.CheckAnnotation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.CheckAnnotation].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Annotations {
    public enum Request {}
}

extension GitHubContracts5.Repos.CheckRuns.Annotations.Request {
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

extension GitHubContracts5.Repos.CheckRuns.Annotations {
    public enum Reply {}
}

extension GitHubContracts5.Repos.CheckRuns.Annotations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.CheckRuns.Annotations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
