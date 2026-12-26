public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeReview: CodeReview.Interface, Sendable {
        public protocol Interface {
            var settings: GitHubContracts5.Repos.Copilot.CodeReview.Settings { get }
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CodeReview: HTTP.Interface {}
