public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var codeReview: GitHubContracts2.Orgs.Copilot.Policies.CodeReview { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Policies: HTTP.Interface {}
