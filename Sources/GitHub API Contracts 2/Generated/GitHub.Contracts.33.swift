public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot.Metrics.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users28Day: Users28Day.Interface, Sendable {
        public protocol Interface {
            var latest: GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day.Latest { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day: HTTP.Interface {}
