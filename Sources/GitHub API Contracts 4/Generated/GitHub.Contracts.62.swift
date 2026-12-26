public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutomatedSecurityFixes: AutomatedSecurityFixes.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.CheckAutomatedSecurityFixes
            func replace(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.AutomatedSecurityFixes: HTTP.Interface {}

extension GitHubContracts4.Repos.AutomatedSecurityFixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "automated-security-fixes"
    }
}

extension GitHubContracts4.Repos.AutomatedSecurityFixes.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "automated-security-fixes"
    }
}

extension GitHubContracts4.Repos.AutomatedSecurityFixes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "automated-security-fixes"
    }
}
