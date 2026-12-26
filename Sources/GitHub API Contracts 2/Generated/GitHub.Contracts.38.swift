public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copilot: Copilot.Interface, Sendable {
        public protocol Interface {
            var billing: GitHubContracts2.Orgs.Copilot.Billing { get }
            var codeReview: GitHubContracts2.Orgs.Copilot.CodeReview { get }
            var codingAgent: GitHubContracts2.Orgs.Copilot.CodingAgent { get }
            var contentExclusion: GitHubContracts2.Orgs.Copilot.ContentExclusion { get }
            var metrics: GitHubContracts2.Orgs.Copilot.Metrics { get }
            var policies: GitHubContracts2.Orgs.Copilot.Policies { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot: HTTP.Interface {}
