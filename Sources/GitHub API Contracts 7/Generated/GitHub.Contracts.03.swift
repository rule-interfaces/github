public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivateVulnerabilityReporting: PrivateVulnerabilityReporting.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHubContracts7.Repos.PrivateVulnerabilityReporting.Reply.Get
            func replace(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting: HTTP.Interface {}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "private-vulnerability-reporting"
    }
}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "private-vulnerability-reporting"
    }
}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "private-vulnerability-reporting"
    }
}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting {
    public enum Reply {}
}

extension GitHubContracts7.Repos.PrivateVulnerabilityReporting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
