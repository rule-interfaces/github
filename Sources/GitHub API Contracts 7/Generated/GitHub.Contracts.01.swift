public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advisories: Advisories.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts7.Advisories.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.GlobalAdvisory]
            func get(ghsaId: Swift.String) async throws(GitHub.Failure) -> GitHub.GlobalAdvisory
        }
    }
}

extension GitHubContracts7.Advisories: HTTP.Interface {}

extension GitHubContracts7.Advisories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advisories"
        HTTP.Query.form(GitHubContracts7.Advisories.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Advisories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advisories"
        \.ghsaId
    }
}

extension GitHubContracts7.Advisories {
    public enum Request {}
}

extension GitHubContracts7.Advisories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ghsaId: Swift.String?
        public var type: GitHubContracts7.Advisories.Request.ListQuery.TypeValue?
        public var cveId: Swift.String?
        public var ecosystem: GitHubContracts7.Advisories.Request.ListQuery.Ecosystem?
        public var severity: GitHubContracts7.Advisories.Request.ListQuery.Severity?
        public var cwes: GitHubContracts7.Advisories.Request.ListQuery.Cwes?
        public var isWithdrawn: Bool?
        public var affects: GitHubContracts7.Advisories.Request.ListQuery.Affects?
        public var published: Swift.String?
        public var updated: Swift.String?
        public var modified: Swift.String?
        public var epssPercentage: Swift.String?
        public var epssPercentile: Swift.String?
        public var before: Swift.String?
        public var after: Swift.String?
        public var direction: GitHubContracts7.Advisories.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var sort: GitHubContracts7.Advisories.Request.ListQuery.Sort?

        public init(
            ghsaId: Swift.String? = nil,
            type: GitHubContracts7.Advisories.Request.ListQuery.TypeValue? = nil,
            cveId: Swift.String? = nil,
            ecosystem: GitHubContracts7.Advisories.Request.ListQuery.Ecosystem? = nil,
            severity: GitHubContracts7.Advisories.Request.ListQuery.Severity? = nil,
            cwes: GitHubContracts7.Advisories.Request.ListQuery.Cwes? = nil,
            isWithdrawn: Bool? = nil,
            affects: GitHubContracts7.Advisories.Request.ListQuery.Affects? = nil,
            published: Swift.String? = nil,
            updated: Swift.String? = nil,
            modified: Swift.String? = nil,
            epssPercentage: Swift.String? = nil,
            epssPercentile: Swift.String? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            direction: GitHubContracts7.Advisories.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            sort: GitHubContracts7.Advisories.Request.ListQuery.Sort? = nil
        ) {
            self.ghsaId = ghsaId
            self.type = type
            self.cveId = cveId
            self.ecosystem = ecosystem
            self.severity = severity
            self.cwes = cwes
            self.isWithdrawn = isWithdrawn
            self.affects = affects
            self.published = published
            self.updated = updated
            self.modified = modified
            self.epssPercentage = epssPercentage
            self.epssPercentile = epssPercentile
            self.before = before
            self.after = after
            self.direction = direction
            self.perPage = perPage
            self.sort = sort
        }
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Advisories.Request.ListQuery.Ecosystem {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Advisories.Request.ListQuery.Severity {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Advisories.Request.ListQuery.Cwes {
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

extension GitHubContracts7.Advisories.Request.ListQuery.Affects {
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

extension GitHubContracts7.Advisories.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Advisories.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reviewed
        case malware
        case unreviewed
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public enum Ecosystem: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rubygems
        case npm
        case pip
        case maven
        case nuget
        case composer
        case go
        case rust
        case erlang
        case actions
        case pub
        case other
        case swift
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public enum Severity: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknown
        case low
        case medium
        case high
        case critical
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public indirect enum Cwes: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public indirect enum Affects: Hashable, Sendable, Form.Coded {
        case text(Swift.String)
        case list([Swift.String])
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Advisories.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updated
        case published
        case epssPercentage = "epss_percentage"
        case epssPercentile = "epss_percentile"
    }
}
