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

extension GitHubContracts9.Enterprises.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(enterprise: Swift.String, _ query: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.DependabotAlertWithRepository]
        }
    }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "dependabot/alerts"
        HTTP.Query.form(GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var classification: Swift.String?
        public var state: Swift.String?
        public var severity: Swift.String?
        public var ecosystem: Swift.String?
        public var package: Swift.String?
        public var epssPercentage: Swift.String?
        public var has: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Has?
        public var assignee: Swift.String?
        public var scope: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Scope?
        public var relationship: Swift.String?
        public var sort: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Sort?
        public var direction: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Direction?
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
            has: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Has? = nil,
            assignee: Swift.String? = nil,
            scope: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Scope? = nil,
            relationship: Swift.String? = nil,
            sort: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Direction? = nil,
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

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Has {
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

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Scope {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery {
    public indirect enum Has: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery {
    public enum Scope: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case development
        case runtime
    }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case epssPercentage = "epss_percentage"
    }
}

extension GitHubContracts9.Enterprises.Dependabot.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
