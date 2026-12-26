public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7.Repos.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ query: GitHubContracts7.Repos.Rules.Branches.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleDetailed]
        }
    }
}

extension GitHubContracts7.Repos.Rules.Branches: HTTP.Interface {}

extension GitHubContracts7.Repos.Rules.Branches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "rules/branches"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts7.Repos.Rules.Branches.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.Rules.Branches {
    public enum Request {}
}

extension GitHubContracts7.Repos.Rules.Branches.Request {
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
