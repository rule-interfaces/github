public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copilot: Copilot.Interface, Sendable {
        public protocol Interface {
            var metrics: GitHubContracts9.Enterprises.Copilot.Metrics { get }
            var policies: GitHubContracts9.Enterprises.Copilot.Policies { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot: HTTP.Interface {}
