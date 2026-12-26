public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var cache: GitHubContracts1.Orgs.Actions.Cache { get }
            var hostedRunners: GitHubContracts1.Orgs.Actions.HostedRunners { get }
            var oidc: GitHubContracts1.Orgs.Actions.Oidc { get }
            var permissions: GitHubContracts1.Orgs.Actions.Permissions { get }
            var policies: GitHubContracts1.Orgs.Actions.Policies { get }
            var runnerGroups: GitHubContracts1.Orgs.Actions.RunnerGroups { get }
            var runners: GitHubContracts1.Orgs.Actions.Runners { get }
            var secrets: GitHubContracts1.Orgs.Actions.Secrets { get }
            var variables: GitHubContracts1.Orgs.Actions.Variables { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions: HTTP.Interface {}
