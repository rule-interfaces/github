public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            var branchesWhereHead: GitHubContracts5.Repos.Commits.BranchesWhereHead { get }
            var comments: GitHubContracts5.Repos.Commits.Comments { get }
            var pulls: GitHubContracts5.Repos.Commits.Pulls { get }
            var checkRuns: GitHubContracts5.Repos.Commits.CheckRuns { get }
            var checkSuites: GitHubContracts5.Repos.Commits.CheckSuites { get }
            var status: GitHubContracts5.Repos.Commits.Status { get }
            var statuses: GitHubContracts5.Repos.Commits.Statuses { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Commits.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Reply.ListHeaders, [GitHub.Commit]>
            func get(owner: Swift.String, repo: Swift.String, ref: Swift.String, _ query: GitHubContracts5.Repos.Commits.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Commit
        }
    }
}

extension GitHubContracts5.Repos.Commits: HTTP.Interface {}

extension GitHubContracts5.Repos.Commits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Query.form(GitHubContracts5.Repos.Commits.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Commits.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Commit].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Commits.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Commit].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Commits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts5.Repos.Commits.Request.GetQuery.self)
    }
}

extension GitHubContracts5.Repos.Commits {
    public enum Request {}
}

extension GitHubContracts5.Repos.Commits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sha: Swift.String?
        public var path: Swift.String?
        public var author: Swift.String?
        public var committer: Swift.String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sha: Swift.String? = nil,
            path: Swift.String? = nil,
            author: Swift.String? = nil,
            committer: Swift.String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sha = sha
            self.path = path
            self.author = author
            self.committer = committer
            self.since = since
            self.until = until
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Commits.Request {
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

extension GitHubContracts5.Repos.Commits {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Commits.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Commits.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Commits.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
