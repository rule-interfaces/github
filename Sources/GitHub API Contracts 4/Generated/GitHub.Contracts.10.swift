public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos.Actions.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            var logs: GitHubContracts4.Repos.Actions.Jobs.Steps.Logs { get }
        }
    }
}

extension GitHubContracts4.Repos.Actions.Jobs.Steps: HTTP.Interface {}
