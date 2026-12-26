public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts2.Orgs.Migrations.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lock: Lock.Interface, Sendable {
        public protocol Interface {
            func delete(org: Swift.String, migrationId: Int64, repoName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Migrations.Repos.Lock: HTTP.Interface {}

extension GitHubContracts2.Orgs.Migrations.Repos.Lock.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "migrations"
        \.migrationId
        "repos"
        \.repoName
        "lock"
    }
}
