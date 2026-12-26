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

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequestedReviewers: RequestedReviewers.Interface, Sendable {
        public protocol Interface {
            var rerequest: GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest { get }
            func get(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders, GitHub.PullRequestReviewRequest>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.PullRequestSimple
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Delete
            ) async throws(GitHub.Failure) -> GitHub.PullRequestSimple
        }
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "requested_reviewers"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.PullRequestReviewRequest.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.PullRequestReviewRequest.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "requested_reviewers"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "requested_reviewers"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Delete.self)
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reviewers: [Swift.String]?
        public var teamReviewers: [Swift.String]?

        public init(reviewers: [Swift.String]? = nil, teamReviewers: [Swift.String]? = nil) {
            self.reviewers = reviewers
            self.teamReviewers = teamReviewers
        }
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reviewers: [Swift.String]
        public var teamReviewers: [Swift.String]?

        public init(reviewers: [Swift.String], teamReviewers: [Swift.String]? = nil) {
            self.reviewers = reviewers
            self.teamReviewers = teamReviewers
        }
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
