public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ArtifactAndLogRetention: ArtifactAndLogRetention.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsArtifactAndLogRetentionResponse
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/artifact-and-log-retention"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/artifact-and-log-retention"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var days: Int64

        public init(days: Int64) {
            self.days = days
        }
    }
}
