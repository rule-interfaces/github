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

extension GitHubContracts5.Repos.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.DependabotAlert]
            func get(owner: Swift.String, repo: Swift.String, alertNumber: Int64) async throws(GitHub.Failure) -> GitHub.DependabotAlert
            func update(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ request: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.DependabotAlert
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts: HTTP.Interface {}

extension GitHubContracts5.Repos.Dependabot.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependabot/alerts"
        HTTP.Query.form(GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependabot/alerts"
        \.alertNumber
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "dependabot/alerts"
        \.alertNumber
        HTTP.Body.json(GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts {
    public enum Request {}
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var classification: Swift.String?
        public var state: Swift.String?
        public var severity: Swift.String?
        public var ecosystem: Swift.String?
        public var package: Swift.String?
        public var manifest: Swift.String?
        public var epssPercentage: Swift.String?
        public var has: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Has?
        public var assignee: Swift.String?
        public var scope: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Scope?
        public var relationship: Swift.String?
        public var sort: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Sort?
        public var direction: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?

        public init(
            classification: Swift.String? = nil,
            state: Swift.String? = nil,
            severity: Swift.String? = nil,
            ecosystem: Swift.String? = nil,
            package: Swift.String? = nil,
            manifest: Swift.String? = nil,
            epssPercentage: Swift.String? = nil,
            has: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Has? = nil,
            assignee: Swift.String? = nil,
            scope: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
            relationship: Swift.String? = nil,
            sort: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            perPage: Int64? = nil
        ) {
            self.classification = classification
            self.state = state
            self.severity = severity
            self.ecosystem = ecosystem
            self.package = package
            self.manifest = manifest
            self.epssPercentage = epssPercentage
            self.has = has
            self.assignee = assignee
            self.scope = scope
            self.relationship = relationship
            self.sort = sort
            self.direction = direction
            self.before = before
            self.after = after
            self.perPage = perPage
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.State?
        public var dismissedReason: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.DismissedReason?
        public var dismissedComment: Swift.String?
        public var assignees: [Swift.String]?
        public var agentAssignment: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.AgentAssignment?

        public init(
            state: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.State? = nil,
            dismissedReason: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.DismissedReason? = nil,
            dismissedComment: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            agentAssignment: GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.AgentAssignment? = nil
        ) {
            self.state = state
            self.dismissedReason = dismissedReason
            self.dismissedComment = dismissedComment
            self.assignees = assignees
            self.agentAssignment = agentAssignment
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Has {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Form.Repeated(Swift.String.fields), node) { return .list(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Swift.String.fields).serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Scope {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery {
    public indirect enum Has: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery {
    public enum Scope: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case development
        case runtime
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case epssPercentage = "epss_percentage"
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "dismissed": .dismissed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .dismissed: "dismissed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.Update.DismissedReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "fix_started": .fixStarted
            case "inaccurate": .inaccurate
            case "no_bandwidth": .noBandwidth
            case "not_used": .notUsed
            case "tolerable_risk": .tolerableRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .fixStarted: "fix_started"
        case .inaccurate: "inaccurate"
        case .noBandwidth: "no_bandwidth"
        case .notUsed: "not_used"
        case .tolerableRisk: "tolerable_risk"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dismissed
        case open
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.Update {
    public enum DismissedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixStarted
        case inaccurate
        case noBandwidth
        case notUsed
        case tolerableRisk
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.Dependabot.Alerts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentAssignment: Hashable, Sendable, JSON.Coded {
        public var customInstructions: Swift.String?
        public var customAgent: Swift.String?
        public var model: Swift.String?

        public init(customInstructions: Swift.String? = nil, customAgent: Swift.String? = nil, model: Swift.String? = nil) {
            self.customInstructions = customInstructions
            self.customAgent = customAgent
            self.model = model
        }
    }
}
