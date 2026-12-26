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

extension GitHubContracts5.Repos.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuses: Statuses.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                deploymentId: Int64,
                _ query: GitHubContracts5.Repos.Deployments.Statuses.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders, [GitHub.DeploymentStatus]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                deploymentId: Int64,
                _ request: GitHubContracts5.Repos.Deployments.Statuses.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders, GitHub.DeploymentStatus>
            func get(owner: Swift.String, repo: Swift.String, deploymentId: Int64, statusId: Int64) async throws(GitHub.Failure) -> GitHub.DeploymentStatus
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses: HTTP.Interface {}

extension GitHubContracts5.Repos.Deployments.Statuses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "deployments"
        \.deploymentId
        "statuses"
        HTTP.Query.form(GitHubContracts5.Repos.Deployments.Statuses.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.DeploymentStatus].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.DeploymentStatus].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "deployments"
        \.deploymentId
        "statuses"
        HTTP.Body.json(GitHubContracts5.Repos.Deployments.Statuses.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.DeploymentStatus.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.DeploymentStatus.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "deployments"
        \.deploymentId
        "statuses"
        \.statusId
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses {
    public enum Request {}
}

extension GitHubContracts5.Repos.Deployments.Statuses.Request {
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

extension GitHubContracts5.Repos.Deployments.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts5.Repos.Deployments.Statuses.Request.Create.State
        public var targetUrl: Swift.String?
        public var logUrl: Swift.String?
        public var description: Swift.String?
        public var environment: Swift.String?
        public var environmentUrl: Swift.String?
        public var autoInactive: Bool?

        public init(
            state: GitHubContracts5.Repos.Deployments.Statuses.Request.Create.State,
            targetUrl: Swift.String? = nil,
            logUrl: Swift.String? = nil,
            description: Swift.String? = nil,
            environment: Swift.String? = nil,
            environmentUrl: Swift.String? = nil,
            autoInactive: Bool? = nil
        ) {
            self.state = state
            self.targetUrl = targetUrl
            self.logUrl = logUrl
            self.description = description
            self.environment = environment
            self.environmentUrl = environmentUrl
            self.autoInactive = autoInactive
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Request.Create.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "error": .error
            case "failure": .failure
            case "inactive": .inactive
            case "in_progress": .inProgress
            case "queued": .queued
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
        case .inactive: "inactive"
        case .inProgress: "in_progress"
        case .queued: "queued"
        case .pending: "pending"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case failure
        case inactive
        case inProgress
        case queued
        case pending
        case success
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Deployments.Statuses.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
