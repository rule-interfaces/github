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

extension GitHubContracts1.Orgs.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ArtifactAndLogRetention: ArtifactAndLogRetention.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsArtifactAndLogRetentionResponse
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/permissions/artifact-and-log-retention"
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions/artifact-and-log-retention"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var days: Int64

        public init(days: Int64) {
            self.days = days
        }
    }
}
