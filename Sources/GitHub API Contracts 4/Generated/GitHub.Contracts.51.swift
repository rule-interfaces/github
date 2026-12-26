public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var artifacts: GitHubContracts4.Repos.Actions.Artifacts { get }
            var cache: GitHubContracts4.Repos.Actions.Cache { get }
            var caches: GitHubContracts4.Repos.Actions.Caches { get }
            var concurrencyGroups: GitHubContracts4.Repos.Actions.ConcurrencyGroups { get }
            var jobs: GitHubContracts4.Repos.Actions.Jobs { get }
            var oidc: GitHubContracts4.Repos.Actions.Oidc { get }
            var organizationSecrets: GitHubContracts4.Repos.Actions.OrganizationSecrets { get }
            var organizationVariables: GitHubContracts4.Repos.Actions.OrganizationVariables { get }
            var permissions: GitHubContracts4.Repos.Actions.Permissions { get }
            var policies: GitHubContracts4.Repos.Actions.Policies { get }
            var runners: GitHubContracts4.Repos.Actions.Runners { get }
            var runs: GitHubContracts4.Repos.Actions.Runs { get }
            var secrets: GitHubContracts4.Repos.Actions.Secrets { get }
            var variables: GitHubContracts4.Repos.Actions.Variables { get }
            var workflows: GitHubContracts4.Repos.Actions.Workflows { get }
        }
    }
}

extension GitHubContracts4.Repos.Actions: HTTP.Interface {}
