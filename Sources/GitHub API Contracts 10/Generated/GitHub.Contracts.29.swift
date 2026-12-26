public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.User.Migrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var lock: GitHubContracts10.User.Migrations.Repos.Lock { get }
        }
    }
}

extension GitHubContracts10.User.Migrations.Repos: HTTP.Interface {}
