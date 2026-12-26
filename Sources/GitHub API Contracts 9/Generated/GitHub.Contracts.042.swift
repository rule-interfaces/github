public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var codeReview: GitHubContracts9.Enterprises.Copilot.Policies.CodeReview { get }
            var codingAgent: GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent { get }
            var copilotInTheCloud: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies: HTTP.Interface {}
