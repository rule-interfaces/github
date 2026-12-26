public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var immutableReleases: GitHubContracts3.Orgs.Settings.ImmutableReleases { get }
            var networkConfigurations: GitHubContracts3.Orgs.Settings.NetworkConfigurations { get }
            var networkSettings: GitHubContracts3.Orgs.Settings.NetworkSettings { get }
        }
    }
}

extension GitHubContracts3.Orgs.Settings: HTTP.Interface {}
