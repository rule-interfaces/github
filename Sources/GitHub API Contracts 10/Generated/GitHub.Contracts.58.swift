public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Docker: Docker.Interface, Sendable {
        public protocol Interface {
            var conflicts: GitHubContracts10.Users.Docker.Conflicts { get }
        }
    }
}

extension GitHubContracts10.Users.Docker: HTTP.Interface {}
