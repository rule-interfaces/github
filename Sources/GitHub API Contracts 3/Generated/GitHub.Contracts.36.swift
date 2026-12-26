public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityManagers: SecurityManagers.Interface, Sendable {
        public protocol Interface {
            var teams: GitHubContracts3.Orgs.SecurityManagers.Teams { get }
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.TeamSimple]
        }
    }
}

extension GitHubContracts3.Orgs.SecurityManagers: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecurityManagers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "security-managers"
    }
}
