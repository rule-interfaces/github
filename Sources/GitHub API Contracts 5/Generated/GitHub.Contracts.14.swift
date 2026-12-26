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

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var autofix: GitHubContracts5.Repos.CodeScanning.Alerts.Autofix { get }
            var instances: GitHubContracts5.Repos.CodeScanning.Alerts.Instances { get }
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.CodeScanningAlertItems]
            func get(owner: Swift.String, repo: Swift.String, alertNumber: Int64) async throws(GitHub.Failure) -> GitHub.CodeScanningAlert
            func update(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ request: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningAlert
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        HTTP.Query.form(GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var toolName: Swift.String?
        public var toolGuid: Swift.String?
        public var page: Int64?
        public var perPage: Int64?
        public var ref: Swift.String?
        public var pr: Int64?
        public var direction: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?
        public var sort: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Sort?
        public var state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.State?
        public var severity: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Severity?
        public var assignees: Swift.String?

        public init(
            toolName: Swift.String? = nil,
            toolGuid: Swift.String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            ref: Swift.String? = nil,
            pr: Int64? = nil,
            direction: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Direction? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            sort: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Sort? = nil,
            state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.State? = nil,
            severity: GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Severity? = nil,
            assignees: Swift.String? = nil
        ) {
            self.toolName = toolName
            self.toolGuid = toolGuid
            self.page = page
            self.perPage = perPage
            self.ref = ref
            self.pr = pr
            self.direction = direction
            self.before = before
            self.after = after
            self.sort = sort
            self.state = state
            self.severity = severity
            self.assignees = assignees
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.State?
        public var dismissedReason: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.DismissedReason?
        public var dismissedComment: Swift.String?
        public var createRequest: Bool?
        public var assignees: [Swift.String]?

        public init(
            state: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.State? = nil,
            dismissedReason: GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.DismissedReason? = nil,
            dismissedComment: Swift.String? = nil,
            createRequest: Bool? = nil,
            assignees: [Swift.String]? = nil
        ) {
            self.state = state
            self.dismissedReason = dismissedReason
            self.dismissedComment = dismissedComment
            self.createRequest = createRequest
            self.assignees = assignees
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery.Severity {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case dismissed
        case fixed
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.ListQuery {
    public enum Severity: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case warning
        case note
        case error
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "dismissed": .dismissed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .dismissed: "dismissed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update.DismissedReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false positive": .falsePositive
            case "won't fix": .wonTFix
            case "used in tests": .usedInTests
            case "mitigated": .mitigated
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false positive"
        case .wonTFix: "won't fix"
        case .usedInTests: "used in tests"
        case .mitigated: "mitigated"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case dismissed
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Request.Update {
    public enum DismissedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case wonTFix
        case usedInTests
        case mitigated
        case other(Swift.String)
    }
}
