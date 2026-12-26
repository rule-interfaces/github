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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAdvisories: SecurityAdvisories.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, _ query: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.RepositoryAdvisory]
        }
    }
}

extension GitHubContracts3.Orgs.SecurityAdvisories: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecurityAdvisories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "security-advisories"
        HTTP.Query.form(GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.self)
    }
}

extension GitHubContracts3.Orgs.SecurityAdvisories {
    public enum Request {}
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Direction?
        public var sort: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Sort?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?
        public var state: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.State?

        public init(
            direction: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Direction? = nil,
            sort: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Sort? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            perPage: Int64? = nil,
            state: GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.State? = nil
        ) {
            self.direction = direction
            self.sort = sort
            self.before = before
            self.after = after
            self.perPage = perPage
            self.state = state
        }
    }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case published
    }
}

extension GitHubContracts3.Orgs.SecurityAdvisories.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case triage
        case draft
        case published
        case closed
    }
}
