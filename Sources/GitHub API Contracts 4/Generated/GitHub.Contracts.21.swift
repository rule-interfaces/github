public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelectedActions: SelectedActions.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.SelectedActions
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.SelectedActions: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/selected-actions"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/selected-actions"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.SelectedActions {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var githubOwnedAllowed: Bool?
        public var verifiedAllowed: Bool?
        public var patternsAllowed: [Swift.String]?

        public init(githubOwnedAllowed: Bool? = nil, verifiedAllowed: Bool? = nil, patternsAllowed: [Swift.String]? = nil) {
            self.githubOwnedAllowed = githubOwnedAllowed
            self.verifiedAllowed = verifiedAllowed
            self.patternsAllowed = patternsAllowed
        }
    }
}
