public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            var orgs: GitHubContracts10.User.Memberships.Orgs { get }
        }
    }
}

extension GitHubContracts10.User.Memberships: HTTP.Interface {}
