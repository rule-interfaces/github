public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependabot: Dependabot.Interface, Sendable {
        public protocol Interface {
            var alerts: GitHubContracts2.Orgs.Dependabot.Alerts { get }
            var repositoryAccess: GitHubContracts2.Orgs.Dependabot.RepositoryAccess { get }
            var secrets: GitHubContracts2.Orgs.Dependabot.Secrets { get }
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot: HTTP.Interface {}
