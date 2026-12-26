public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var reports: GitHubContracts9.Enterprises.Copilot.Metrics.Reports { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics: HTTP.Interface {}
