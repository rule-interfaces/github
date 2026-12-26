public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Docker: Docker.Interface, Sendable {
        public protocol Interface {
            var conflicts: GitHubContracts2.Orgs.Docker.Conflicts { get }
        }
    }
}

extension GitHubContracts2.Orgs.Docker: HTTP.Interface {}
