public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copilot: Copilot.Interface, Sendable {
        public protocol Interface {
            var cloudAgent: GitHubContracts5.Repos.Copilot.CloudAgent { get }
            var codeReview: GitHubContracts5.Repos.Copilot.CodeReview { get }
        }
    }
}

extension GitHubContracts5.Repos.Copilot: HTTP.Interface {}
