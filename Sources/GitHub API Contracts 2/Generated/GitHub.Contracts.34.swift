public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var organizationOneDay: GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay { get }
            var organization28Day: GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day { get }
            var reposOneDay: GitHubContracts2.Orgs.Copilot.Metrics.Reports.ReposOneDay { get }
            var userTeamsOneDay: GitHubContracts2.Orgs.Copilot.Metrics.Reports.UserTeamsOneDay { get }
            var usersOneDay: GitHubContracts2.Orgs.Copilot.Metrics.Reports.UsersOneDay { get }
            var users28Day: GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Metrics.Reports: HTTP.Interface {}
