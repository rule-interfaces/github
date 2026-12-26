public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts5.Repos.Commits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BranchesWhereHead: BranchesWhereHead.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, commitSha: Swift.String) async throws(GitHub.Failure) -> [GitHub.BranchShort]
        }
    }
}

extension GitHubContracts5.Repos.Commits.BranchesWhereHead: HTTP.Interface {}

extension GitHubContracts5.Repos.Commits.BranchesWhereHead.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "commits"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "branches-where-head"
    }
}
