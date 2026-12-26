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
import JSON

extension GitHubContracts5.Repos.Commits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                ref: Swift.String,
                _ query: GitHubContracts5.Repos.Commits.Status.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHub.CombinedCommitStatus
        }
    }
}

extension GitHubContracts5.Repos.Commits.Status: HTTP.Interface {}

extension GitHubContracts5.Repos.Commits.Status.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "status"
        HTTP.Query.form(GitHubContracts5.Repos.Commits.Status.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Commits.Status {
    public enum Request {}
}

extension GitHubContracts5.Repos.Commits.Status.Request {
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
