public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codespaces: Codespaces.Interface, Sendable {
        public protocol Interface {
            var secrets: GitHubContracts10.User.Codespaces.Secrets { get }
            var exports: GitHubContracts10.User.Codespaces.Exports { get }
            var machines: GitHubContracts10.User.Codespaces.Machines { get }
            func list(_ query: GitHubContracts10.User.Codespaces.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Reply.List
            func create(_ request: GitHubContracts10.User.Codespaces.Request.CreateBody) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace>
            func get(codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHub.Codespace
            func update(codespaceName: Swift.String, _ request: GitHubContracts10.User.Codespaces.Request.Update) async throws(GitHub.Failure) -> GitHub.Codespace
            func delete(codespaceName: Swift.String) async throws(GitHub.Failure) -> JSON
            func publish(codespaceName: Swift.String, _ request: GitHubContracts10.User.Codespaces.Request.Publish) async throws(GitHub.Failure) -> GitHub.CodespaceWithFullRepository
            func start(codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHub.Codespace
            func stop(codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHub.Codespace
        }
    }
}

extension GitHubContracts10.User.Codespaces: HTTP.Interface {}

extension GitHubContracts10.User.Codespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/codespaces"
        HTTP.Query.form(GitHubContracts10.User.Codespaces.Request.ListQuery.self)
    }
}

extension GitHubContracts10.User.Codespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/codespaces"
        HTTP.Body.json(GitHubContracts10.User.Codespaces.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.Codespace.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.Codespace.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Codespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user/codespaces/secrets")
        "user/codespaces"
        \.codespaceName
    }
}

extension GitHubContracts10.User.Codespaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "user/codespaces"
        \.codespaceName
        HTTP.Body.json(GitHubContracts10.User.Codespaces.Request.Update.self)
    }
}

extension GitHubContracts10.User.Codespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/codespaces"
        \.codespaceName
    }
}

extension GitHubContracts10.User.Codespaces.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/codespaces"
        \.codespaceName
        "publish"
        HTTP.Body.json(GitHubContracts10.User.Codespaces.Request.Publish.self)
    }
}

extension GitHubContracts10.User.Codespaces.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/codespaces"
        \.codespaceName
        "start"
    }
}

extension GitHubContracts10.User.Codespaces.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/codespaces"
        \.codespaceName
        "stop"
    }
}

extension GitHubContracts10.User.Codespaces {
    public enum Request {}
}

extension GitHubContracts10.User.Codespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var repositoryId: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil, repositoryId: Int64? = nil) {
            self.perPage = perPage
            self.page = page
            self.repositoryId = repositoryId
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case repositoryId(GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId)
        indirect case pullRequest(GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest)
        case other(JSON)
    }
}

extension GitHubContracts10.User.Codespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var machine: Swift.String?
        public var displayName: Swift.String?
        public var recentFolders: [Swift.String]?

        public init(machine: Swift.String? = nil, displayName: Swift.String? = nil, recentFolders: [Swift.String]? = nil) {
            self.machine = machine
            self.displayName = displayName
            self.recentFolders = recentFolders
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var `private`: Bool?

        public init(name: Swift.String? = nil, private: Bool? = nil) {
            self.name = name
            self.`private` = `private`
        }
    }
}

extension GitHubContracts10.User.Codespaces {
    public enum Reply {}
}

extension GitHubContracts10.User.Codespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var codespaces: [GitHub.Codespace]

        public init(totalCount: Int64, codespaces: [GitHub.Codespace]) {
            self.totalCount = totalCount
            self.codespaces = codespaces
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId.Geo {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "EuropeWest": .europeWest
            case "SoutheastAsia": .southeastAsia
            case "UsEast": .usEast
            case "UsWest": .usWest
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .europeWest: "EuropeWest"
        case .southeastAsia: "SoutheastAsia"
        case .usEast: "UsEast"
        case .usWest: "UsWest"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId {
    public enum Geo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case europeWest
        case southeastAsia
        case usEast
        case usWest
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.Geo {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "EuropeWest": .europeWest
            case "SoutheastAsia": .southeastAsia
            case "UsEast": .usEast
            case "UsWest": .usWest
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .europeWest: "EuropeWest"
        case .southeastAsia: "SoutheastAsia"
        case .usEast: "UsEast"
        case .usWest: "UsWest"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestValue: Hashable, Sendable, JSON.Coded {
        public var pullRequestNumber: Int64
        public var repositoryId: Int64

        public init(pullRequestNumber: Int64, repositoryId: Int64) {
            self.pullRequestNumber = pullRequestNumber
            self.repositoryId = repositoryId
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest {
    public enum Geo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case europeWest
        case southeastAsia
        case usEast
        case usWest
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["repository_id"]) { return .repositoryId(try GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["pull_request"]) { return .pullRequest(try GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .repositoryId(let value): try GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId.coder.json(value)
                case .pullRequest(let value): try GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryId: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64
        public var ref: Swift.String?
        public var location: Swift.String?
        public var geo: GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId.Geo?
        public var clientIp: Swift.String?
        public var machine: Swift.String?
        public var devcontainerPath: Swift.String?
        public var multiRepoPermissionsOptOut: Bool?
        public var workingDirectory: Swift.String?
        public var idleTimeoutMinutes: Int64?
        public var displayName: Swift.String?
        public var retentionPeriodMinutes: Int64?

        public init(
            repositoryId: Int64,
            ref: Swift.String? = nil,
            location: Swift.String? = nil,
            geo: GitHubContracts10.User.Codespaces.Request.CreateBody.RepositoryId.Geo? = nil,
            clientIp: Swift.String? = nil,
            machine: Swift.String? = nil,
            devcontainerPath: Swift.String? = nil,
            multiRepoPermissionsOptOut: Bool? = nil,
            workingDirectory: Swift.String? = nil,
            idleTimeoutMinutes: Int64? = nil,
            displayName: Swift.String? = nil,
            retentionPeriodMinutes: Int64? = nil
        ) {
            self.repositoryId = repositoryId
            self.ref = ref
            self.location = location
            self.geo = geo
            self.clientIp = clientIp
            self.machine = machine
            self.devcontainerPath = devcontainerPath
            self.multiRepoPermissionsOptOut = multiRepoPermissionsOptOut
            self.workingDirectory = workingDirectory
            self.idleTimeoutMinutes = idleTimeoutMinutes
            self.displayName = displayName
            self.retentionPeriodMinutes = retentionPeriodMinutes
        }
    }
}

extension GitHubContracts10.User.Codespaces.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var pullRequest: GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.PullRequestValue
        public var location: Swift.String?
        public var geo: GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.Geo?
        public var machine: Swift.String?
        public var devcontainerPath: Swift.String?
        public var workingDirectory: Swift.String?
        public var idleTimeoutMinutes: Int64?

        public init(
            pullRequest: GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.PullRequestValue,
            location: Swift.String? = nil,
            geo: GitHubContracts10.User.Codespaces.Request.CreateBody.PullRequest.Geo? = nil,
            machine: Swift.String? = nil,
            devcontainerPath: Swift.String? = nil,
            workingDirectory: Swift.String? = nil,
            idleTimeoutMinutes: Int64? = nil
        ) {
            self.pullRequest = pullRequest
            self.location = location
            self.geo = geo
            self.machine = machine
            self.devcontainerPath = devcontainerPath
            self.workingDirectory = workingDirectory
            self.idleTimeoutMinutes = idleTimeoutMinutes
        }
    }
}
