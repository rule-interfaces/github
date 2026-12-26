public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users28Day: Users28Day.Interface, Sendable {
        public protocol Interface {
            var latest: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day.Latest { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day: HTTP.Interface {}
