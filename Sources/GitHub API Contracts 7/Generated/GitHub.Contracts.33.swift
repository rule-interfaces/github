public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var locations: GitHubContracts7.Repos.SecretScanning.Alerts.Locations { get }
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.SecretScanningAlert]
            func get(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ query: GitHubContracts7.Repos.SecretScanning.Alerts.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.SecretScanningAlertWithMetadata
            func update(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ request: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.SecretScanningAlertWithMetadata
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/alerts"
        HTTP.Query.form(GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/alerts"
        \.alertNumber
        HTTP.Query.form(GitHubContracts7.Repos.SecretScanning.Alerts.Request.GetQuery.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "secret-scanning/alerts"
        \.alertNumber
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.State?
        public var secretType: Swift.String?
        public var excludeSecretTypes: Swift.String?
        public var excludeProviders: Swift.String?
        public var providers: Swift.String?
        public var resolution: Swift.String?
        public var assignee: Swift.String?
        public var sort: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Sort?
        public var direction: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var validity: Swift.String?
        public var isPubliclyLeaked: Bool?
        public var isMultiRepo: Bool?
        public var hideSecret: Bool?
        public var isBypassed: Bool?
        public var includedMetadata: Swift.String?
        public var ownerEmailHash: Swift.String?

        public init(
            state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.State? = nil,
            secretType: Swift.String? = nil,
            excludeSecretTypes: Swift.String? = nil,
            excludeProviders: Swift.String? = nil,
            providers: Swift.String? = nil,
            resolution: Swift.String? = nil,
            assignee: Swift.String? = nil,
            sort: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            validity: Swift.String? = nil,
            isPubliclyLeaked: Bool? = nil,
            isMultiRepo: Bool? = nil,
            hideSecret: Bool? = nil,
            isBypassed: Bool? = nil,
            includedMetadata: Swift.String? = nil,
            ownerEmailHash: Swift.String? = nil
        ) {
            self.state = state
            self.secretType = secretType
            self.excludeSecretTypes = excludeSecretTypes
            self.excludeProviders = excludeProviders
            self.providers = providers
            self.resolution = resolution
            self.assignee = assignee
            self.sort = sort
            self.direction = direction
            self.page = page
            self.perPage = perPage
            self.before = before
            self.after = after
            self.validity = validity
            self.isPubliclyLeaked = isPubliclyLeaked
            self.isMultiRepo = isMultiRepo
            self.hideSecret = hideSecret
            self.isBypassed = isBypassed
            self.includedMetadata = includedMetadata
            self.ownerEmailHash = ownerEmailHash
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hideSecret: Bool?

        public init(hideSecret: Bool? = nil) {
            self.hideSecret = hideSecret
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.State?
        public var resolution: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Resolution?
        public var resolutionComment: Swift.String?
        public var assignee: Swift.String?
        public var validity: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Validity?

        public init(
            state: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.State? = nil,
            resolution: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Resolution? = nil,
            resolutionComment: Swift.String? = nil,
            assignee: Swift.String? = nil,
            validity: GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Validity? = nil
        ) {
            self.state = state
            self.resolution = resolution
            self.resolutionComment = resolutionComment
            self.assignee = assignee
            self.validity = validity
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case resolved
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Resolution {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "wont_fix": .wontFix
            case "revoked": .revoked
            case "used_in_tests": .usedInTests
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false_positive"
        case .wontFix: "wont_fix"
        case .revoked: "revoked"
        case .usedInTests: "used_in_tests"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update.Validity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case resolved
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case wontFix
        case revoked
        case usedInTests
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Request.Update {
    public enum Validity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(Swift.String)
    }
}
