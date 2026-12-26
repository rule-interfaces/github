public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeReview: CodeReview.Interface, Sendable {
        public protocol Interface {
            var runner: GitHubContracts2.Orgs.Copilot.CodeReview.Runner { get }
            var settings: GitHubContracts2.Orgs.Copilot.CodeReview.Settings { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview: HTTP.Interface {}
