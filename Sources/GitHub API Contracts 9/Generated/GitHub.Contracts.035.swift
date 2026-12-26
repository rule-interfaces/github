public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Copilot.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var enterpriseOneDay: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.EnterpriseOneDay { get }
            var enterprise28Day: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day { get }
            var reposOneDay: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay { get }
            var userTeamsOneDay: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UserTeamsOneDay { get }
            var usersOneDay: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UsersOneDay { get }
            var users28Day: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports: HTTP.Interface {}
