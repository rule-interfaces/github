public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Migrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var lock: GitHubContracts2.Orgs.Migrations.Repos.Lock { get }
        }
    }
}

extension GitHubContracts2.Orgs.Migrations.Repos: HTTP.Interface {}
