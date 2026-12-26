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

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reviews: Reviews.Interface, Sendable {
        public protocol Interface {
            var comments: GitHubContracts7.Repos.Pulls.Reviews.Comments { get }
            var dismissals: GitHubContracts7.Repos.Pulls.Reviews.Dismissals { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ query: GitHubContracts7.Repos.Pulls.Reviews.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reviews.Reply.ListHeaders, [GitHub.PullRequestReview]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Reviews.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.PullRequestReview
            func get(owner: Swift.String, repo: Swift.String, pullNumber: Int64, reviewId: Int64) async throws(GitHub.Failure) -> GitHub.PullRequestReview
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                reviewId: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Reviews.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.PullRequestReview
            func delete(owner: Swift.String, repo: Swift.String, pullNumber: Int64, reviewId: Int64) async throws(GitHub.Failure) -> GitHub.PullRequestReview
            func events(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                reviewId: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Reviews.Request.Events
            ) async throws(GitHub.Failure) -> GitHub.PullRequestReview
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.Reviews.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Reviews.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Reviews.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.PullRequestReview].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Reviews.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.PullRequestReview].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Reviews.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}/reactions")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        \.reviewId
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        \.reviewId
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Reviews.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        \.reviewId
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Events: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "reviews"
        \.reviewId
        "events"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Reviews.Request.Events.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request {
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

extension GitHubContracts7.Repos.Pulls.Reviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commitId: Swift.String?
        public var body: Swift.String?
        public var event: GitHubContracts7.Repos.Pulls.Reviews.Request.Create.Event?
        public var comments: [GitHubContracts7.Repos.Pulls.Reviews.Request.Create.Comments]?

        public init(
            commitId: Swift.String? = nil,
            body: Swift.String? = nil,
            event: GitHubContracts7.Repos.Pulls.Reviews.Request.Create.Event? = nil,
            comments: [GitHubContracts7.Repos.Pulls.Reviews.Request.Create.Comments]? = nil
        ) {
            self.commitId = commitId
            self.body = body
            self.event = event
            self.comments = comments
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var event: GitHubContracts7.Repos.Pulls.Reviews.Request.Events.Event
        public var body: Swift.String?

        public init(event: GitHubContracts7.Repos.Pulls.Reviews.Request.Events.Event, body: Swift.String? = nil) {
            self.event = event
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.Reviews.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request.Create.Event {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "APPROVE": .approve
            case "REQUEST_CHANGES": .requestChanges
            case "COMMENT": .comment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approve: "APPROVE"
        case .requestChanges: "REQUEST_CHANGES"
        case .comment: "COMMENT"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request.Create {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case requestChanges
        case comment
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comments: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var body: Swift.String
        public var position: Int64?
        public var line: Int64?
        public var side: Swift.String?
        public var startLine: Int64?
        public var startSide: Swift.String?

        public init(path: Swift.String, body: Swift.String, position: Int64? = nil, line: Int64? = nil, side: Swift.String? = nil, startLine: Int64? = nil, startSide: Swift.String? = nil) {
            self.path = path
            self.body = body
            self.position = position
            self.line = line
            self.side = side
            self.startLine = startLine
            self.startSide = startSide
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request.Events.Event {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "APPROVE": .approve
            case "REQUEST_CHANGES": .requestChanges
            case "COMMENT": .comment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approve: "APPROVE"
        case .requestChanges: "REQUEST_CHANGES"
        case .comment: "COMMENT"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Reviews.Request.Events {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case requestChanges
        case comment
        case other(Swift.String)
    }
}
