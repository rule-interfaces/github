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

extension GitHubContracts6.Repos.Issues.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reactions: Reactions.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                commentId: Int64,
                _ query: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders, [GitHub.Reaction]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                commentId: Int64,
                _ request: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Reaction>
            func delete(owner: Swift.String, repo: Swift.String, commentId: Int64, reactionId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        "reactions"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Reaction].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Reaction].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        "reactions"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.Reaction.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.Reaction.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        "reactions"
        \.reactionId
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.Content?
        public var perPage: Int64?
        public var page: Int64?

        public init(content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.Content? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.content = content
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.Content

        public init(content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.Content) {
            self.content = content
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.Content {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery {
    public enum Content: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plusOne = "+1"
        case minusOne = "-1"
        case laugh
        case confused
        case heart
        case hooray
        case rocket
        case eyes
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.Content {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "+1": .plusOne
            case "-1": .minusOne
            case "laugh": .laugh
            case "confused": .confused
            case "heart": .heart
            case "hooray": .hooray
            case "rocket": .rocket
            case "eyes": .eyes
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .plusOne: "+1"
        case .minusOne: "-1"
        case .laugh: "laugh"
        case .confused: "confused"
        case .heart: "heart"
        case .hooray: "hooray"
        case .rocket: "rocket"
        case .eyes: "eyes"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create {
    public enum Content: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plusOne
        case minusOne
        case laugh
        case confused
        case heart
        case hooray
        case rocket
        case eyes
        case other(Swift.String)
    }
}
