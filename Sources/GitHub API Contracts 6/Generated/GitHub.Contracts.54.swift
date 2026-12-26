import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts6.Repos.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var latest: GitHubContracts6.Repos.Pages.Builds.Latest { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Pages.Builds.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders, [GitHub.PageBuild]>
            func create(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.PageBuildStatus
            func get(owner: Swift.String, repo: Swift.String, buildId: Int64) async throws(GitHub.Failure) -> GitHub.PageBuild
        }
    }
}

extension GitHubContracts6.Repos.Pages.Builds: HTTP.Interface {}

extension GitHubContracts6.Repos.Pages.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pages/builds"
        HTTP.Query.form(GitHubContracts6.Repos.Pages.Builds.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.PageBuild].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.PageBuild].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Pages.Builds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pages/builds"
    }
}

extension GitHubContracts6.Repos.Pages.Builds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pages/builds/latest")
        "repos"
        \.owner
        \.repo
        "pages/builds"
        \.buildId
    }
}

extension GitHubContracts6.Repos.Pages.Builds {
    public enum Request {}
}

extension GitHubContracts6.Repos.Pages.Builds.Request {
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

extension GitHubContracts6.Repos.Pages.Builds {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Pages.Builds.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Pages.Builds.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
