public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Actions.HostedRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var custom: GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom { get }
            var githubOwned: GitHubContracts1.Orgs.Actions.HostedRunners.Images.GithubOwned { get }
            var partner: GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Images: HTTP.Interface {}
