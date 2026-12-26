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
public import JSON_Macros

extension GitHubContracts7.Repos.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var reactions: GitHubContracts7.Repos.Pulls.Comments.Reactions { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders, [GitHub.PullRequestReviewComment]>
            func get(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.PullRequestReviewComment
            func update(
                owner: Swift.String,
                repo: Swift.String,
                commentId: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Comments.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.PullRequestReviewComment
            func delete(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure)
            func list(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ query: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders, [GitHub.PullRequestReviewComment]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Comments.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders, GitHub.PullRequestReviewComment>
            func replies(
                owner: Swift.String,
                repo: Swift.String,
                pullNumber: Int64,
                commentId: Int64,
                _ request: GitHubContracts7.Repos.Pulls.Comments.Request.Replies
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders, GitHub.PullRequestReviewComment>
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments: HTTP.Interface {}

extension GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pulls/comments"
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders>, HTTP.Reply.JSON<[GitHub.PullRequestReviewComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders.self), HTTP.Reply.JSON([GitHub.PullRequestReviewComment].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pulls/comments"
        \.commentId
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "pulls/comments"
        \.commentId
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Comments.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "pulls/comments"
        \.commentId
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.ListOwnerRepoPullNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/pulls/comments/{}")
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "comments"
        HTTP.Query.form(GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders>,
                HTTP.Reply.JSON<[GitHub.PullRequestReviewComment].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders.self), HTTP.Reply.JSON([GitHub.PullRequestReviewComment].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "comments"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Comments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.PullRequestReviewComment.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.PullRequestReviewComment.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Replies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "pulls"
        \.pullNumber
        "comments"
        \.commentId
        "replies"
        HTTP.Body.json(GitHubContracts7.Repos.Pulls.Comments.Request.Replies.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders>, HTTP.Reply.JSON<GitHub.PullRequestReviewComment.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders.self), HTTP.Reply.JSON(GitHub.PullRequestReviewComment.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments {
    public enum Request {}
}

extension GitHubContracts7.Repos.Pulls.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Sort?
        public var direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Sort? = nil,
            direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoPullNumberQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Sort?
        public var direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Sort? = nil,
            direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String
        public var commitId: Swift.String
        public var path: Swift.String
        public var position: Int64?
        public var side: GitHubContracts7.Repos.Pulls.Comments.Request.Create.Side?
        public var line: Int64?
        public var startLine: Int64?
        public var startSide: GitHubContracts7.Repos.Pulls.Comments.Request.Create.StartSide?
        public var inReplyTo: Int64?
        public var subjectType: GitHubContracts7.Repos.Pulls.Comments.Request.Create.SubjectType?

        public init(
            body: Swift.String,
            commitId: Swift.String,
            path: Swift.String,
            position: Int64? = nil,
            side: GitHubContracts7.Repos.Pulls.Comments.Request.Create.Side? = nil,
            line: Int64? = nil,
            startLine: Int64? = nil,
            startSide: GitHubContracts7.Repos.Pulls.Comments.Request.Create.StartSide? = nil,
            inReplyTo: Int64? = nil,
            subjectType: GitHubContracts7.Repos.Pulls.Comments.Request.Create.SubjectType? = nil
        ) {
            self.body = body
            self.commitId = commitId
            self.path = path
            self.position = position
            self.side = side
            self.line = line
            self.startLine = startLine
            self.startSide = startSide
            self.inReplyTo = inReplyTo
            self.subjectType = subjectType
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replies: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply {
    public struct ListOwnerRepoQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply {
    public struct ListOwnerRepoPullNumberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply {
    public struct RepliesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case createdAt = "created_at"
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create.Side {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create.StartSide {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            case "side": .side
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .side: "side"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create.SubjectType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "line": .line
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .line: "line"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create {
    public enum StartSide: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case side
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Request.Create {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case line
        case file
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
