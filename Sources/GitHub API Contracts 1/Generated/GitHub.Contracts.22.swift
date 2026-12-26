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

extension GitHubContracts1.Orgs.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelectedActions: SelectedActions.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.SelectedActions
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelectedActions: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/permissions/selected-actions"
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions/selected-actions"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelectedActions {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Request {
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
