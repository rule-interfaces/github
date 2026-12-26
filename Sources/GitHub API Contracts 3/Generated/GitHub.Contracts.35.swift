public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts3.Orgs.SecurityManagers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func replace(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure)
            func delete(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.SecurityManagers.Teams: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecurityManagers.Teams.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "security-managers/teams"
        \.teamSlug
    }
}

extension GitHubContracts3.Orgs.SecurityManagers.Teams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "security-managers/teams"
        \.teamSlug
    }
}
