public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7.Repos.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                rulesetId: Int64,
                _ query: GitHubContracts7.Repos.Rulesets.History.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.RulesetVersion]
            func get(owner: Swift.String, repo: Swift.String, rulesetId: Int64, versionId: Int64) async throws(GitHub.Failure) -> GitHub.RulesetVersionWithState
        }
    }
}

extension GitHubContracts7.Repos.Rulesets.History: HTTP.Interface {}

extension GitHubContracts7.Repos.Rulesets.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/rulesets/rule-suites/{}")
        "repos"
        \.owner
        \.repo
        "rulesets"
        \.rulesetId
        "history"
        HTTP.Query.form(GitHubContracts7.Repos.Rulesets.History.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.Rulesets.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "rulesets"
        \.rulesetId
        "history"
        \.versionId
    }
}

extension GitHubContracts7.Repos.Rulesets.History {
    public enum Request {}
}

extension GitHubContracts7.Repos.Rulesets.History.Request {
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
