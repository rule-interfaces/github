public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var reports: GitHubContracts2.Orgs.Copilot.Metrics.Reports { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Metrics: HTTP.Interface {}
