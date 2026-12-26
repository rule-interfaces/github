public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot.Metrics.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization28Day: Organization28Day.Interface, Sendable {
        public protocol Interface {
            var latest: GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day.Latest { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day: HTTP.Interface {}
