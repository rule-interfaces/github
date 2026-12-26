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

extension GitHubContracts2.Orgs.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, _ query: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.DependabotAlertWithRepository]
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts: HTTP.Interface {}

extension GitHubContracts2.Orgs.Dependabot.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "dependabot/alerts"
        HTTP.Query.form(GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var classification: Swift.String?
        public var state: Swift.String?
        public var severity: Swift.String?
        public var ecosystem: Swift.String?
        public var package: Swift.String?
        public var epssPercentage: Swift.String?
        public var artifactRegistryUrl: Swift.String?
        public var artifactRegistry: Swift.String?
        public var has: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has?
        public var assignee: Swift.String?
        public var runtimeRisk: Swift.String?
        public var scope: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Scope?
        public var relationship: Swift.String?
        public var sort: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Sort?
        public var direction: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?

        public init(
            classification: Swift.String? = nil,
            state: Swift.String? = nil,
            severity: Swift.String? = nil,
            ecosystem: Swift.String? = nil,
            package: Swift.String? = nil,
            epssPercentage: Swift.String? = nil,
            artifactRegistryUrl: Swift.String? = nil,
            artifactRegistry: Swift.String? = nil,
            has: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has? = nil,
            assignee: Swift.String? = nil,
            runtimeRisk: Swift.String? = nil,
            scope: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
            relationship: Swift.String? = nil,
            sort: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            perPage: Int64? = nil
        ) {
            self.classification = classification
            self.state = state
            self.severity = severity
            self.ecosystem = ecosystem
            self.package = package
            self.epssPercentage = epssPercentage
            self.artifactRegistryUrl = artifactRegistryUrl
            self.artifactRegistry = artifactRegistry
            self.has = has
            self.assignee = assignee
            self.runtimeRisk = runtimeRisk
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

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has.List {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has {
    public static var fields: GitHub.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = GitHub.read(Form.Repeated(GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has.List.fields), node) { return .list(value) }
                if let value = GitHub.read(Swift.String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has.List.fields).serialize(value, into: &node)
                case .text(let value): try Swift.String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has {
    public enum List: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case patch
        case deployment
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Scope {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery {
    public indirect enum Has: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery.Has.List])
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery {
    public enum Scope: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case development
        case runtime
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case epssPercentage = "epss_percentage"
    }
}

extension GitHubContracts2.Orgs.Dependabot.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
