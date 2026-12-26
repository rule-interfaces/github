public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codespaces: Codespaces.Interface, Sendable {
        public protocol Interface {
            var devcontainers: GitHubContracts5.Repos.Codespaces.Devcontainers { get }
            var machines: GitHubContracts5.Repos.Codespaces.Machines { get }
            var new: GitHubContracts5.Repos.Codespaces.New { get }
            var permissionsCheck: GitHubContracts5.Repos.Codespaces.PermissionsCheck { get }
            var secrets: GitHubContracts5.Repos.Codespaces.Secrets { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Codespaces.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.Reply.List
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.Codespaces.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Codespace>
        }
    }
}

extension GitHubContracts5.Repos.Codespaces: HTTP.Interface {}

extension GitHubContracts5.Repos.Codespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codespaces"
        HTTP.Query.form(GitHubContracts5.Repos.Codespaces.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Codespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "codespaces"
        HTTP.Body.json(GitHubContracts5.Repos.Codespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.Codespace.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.Codespace.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Codespaces {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codespaces.Request {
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

extension GitHubContracts5.Repos.Codespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String?
        public var location: Swift.String?
        public var geo: GitHubContracts5.Repos.Codespaces.Request.Create.Geo?
        public var clientIp: Swift.String?
        public var machine: Swift.String?
        public var devcontainerPath: Swift.String?
        public var multiRepoPermissionsOptOut: Bool?
        public var workingDirectory: Swift.String?
        public var idleTimeoutMinutes: Int64?
        public var displayName: Swift.String?
        public var retentionPeriodMinutes: Int64?

        public init(
            ref: Swift.String? = nil,
            location: Swift.String? = nil,
            geo: GitHubContracts5.Repos.Codespaces.Request.Create.Geo? = nil,
            clientIp: Swift.String? = nil,
            machine: Swift.String? = nil,
            devcontainerPath: Swift.String? = nil,
            multiRepoPermissionsOptOut: Bool? = nil,
            workingDirectory: Swift.String? = nil,
            idleTimeoutMinutes: Int64? = nil,
            displayName: Swift.String? = nil,
            retentionPeriodMinutes: Int64? = nil
        ) {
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

extension GitHubContracts5.Repos.Codespaces {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Codespaces.Reply {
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

extension GitHubContracts5.Repos.Codespaces.Request.Create.Geo {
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

extension GitHubContracts5.Repos.Codespaces.Request.Create {
    public enum Geo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case europeWest
        case southeastAsia
        case usEast
        case usWest
        case other(Swift.String)
    }
}
