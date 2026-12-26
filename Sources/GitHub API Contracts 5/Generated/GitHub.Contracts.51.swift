public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudAgent: CloudAgent.Interface, Sendable {
        public protocol Interface {
            var configuration: GitHubContracts5.Repos.Copilot.CloudAgent.Configuration { get }
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CloudAgent: HTTP.Interface {}
