public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependabot: Dependabot.Interface, Sendable {
        public protocol Interface {
            var alerts: GitHubContracts5.Repos.Dependabot.Alerts { get }
            var runnerSettings: GitHubContracts5.Repos.Dependabot.RunnerSettings { get }
            var secrets: GitHubContracts5.Repos.Dependabot.Secrets { get }
            var updates: GitHubContracts5.Repos.Dependabot.Updates { get }
        }
    }
}

extension GitHubContracts5.Repos.Dependabot: HTTP.Interface {}
