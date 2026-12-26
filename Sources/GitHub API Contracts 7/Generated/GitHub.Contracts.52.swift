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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuses: Statuses.Interface, Sendable {
        public protocol Interface {
            func update(
                owner: Swift.String,
                repo: Swift.String,
                sha: Swift.String,
                _ request: GitHubContracts7.Repos.Statuses.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders, GitHub.Status>
        }
    }
}

extension GitHubContracts7.Repos.Statuses: HTTP.Interface {}

extension GitHubContracts7.Repos.Statuses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "statuses"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Body.json(GitHubContracts7.Repos.Statuses.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders>, HTTP.Reply.JSON<GitHub.Status.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders.self), HTTP.Reply.JSON(GitHub.Status.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Statuses {
    public enum Request {}
}

extension GitHubContracts7.Repos.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts7.Repos.Statuses.Request.Update.State
        public var targetUrl: Swift.String?
        public var description: Swift.String?
        public var context: Swift.String?

        public init(state: GitHubContracts7.Repos.Statuses.Request.Update.State, targetUrl: Swift.String? = nil, description: Swift.String? = nil, context: Swift.String? = nil) {
            self.state = state
            self.targetUrl = targetUrl
            self.description = description
            self.context = context
        }
    }
}

extension GitHubContracts7.Repos.Statuses {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Statuses.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Statuses.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "error": .error
            case "failure": .failure
            case "pending": .pending
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .error: "error"
        case .failure: "failure"
        case .pending: "pending"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Statuses.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case failure
        case pending
        case success
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
