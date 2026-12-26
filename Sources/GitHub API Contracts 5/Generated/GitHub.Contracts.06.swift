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

extension GitHubContracts5.Repos.CodeQuality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.CodeQualityFinding]
            func get(owner: Swift.String, repo: Swift.String, findingNumber: Int64) async throws(GitHub.Failure) -> GitHub.CodeQualityFinding
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Findings: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeQuality.Findings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-quality/findings"
        HTTP.Query.form(GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-quality/findings"
        \.findingNumber
    }
}

extension GitHubContracts5.Repos.CodeQuality.Findings {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var direction: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.Direction?
        public var before: Swift.String?
        public var after: Swift.String?
        public var state: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.State?

        public init(
            perPage: Int64? = nil,
            direction: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.Direction? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            state: GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.State? = nil
        ) {
            self.perPage = perPage
            self.direction = direction
            self.before = before
            self.after = after
            self.state = state
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts5.Repos.CodeQuality.Findings.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case dismissed
    }
}
