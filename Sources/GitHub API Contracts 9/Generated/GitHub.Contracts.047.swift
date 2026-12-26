public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependabot: Dependabot.Interface, Sendable {
        public protocol Interface {
            var alerts: GitHubContracts9.Enterprises.Dependabot.Alerts { get }
            var repositoryAccess: GitHubContracts9.Enterprises.Dependabot.RepositoryAccess { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Dependabot: HTTP.Interface {}
