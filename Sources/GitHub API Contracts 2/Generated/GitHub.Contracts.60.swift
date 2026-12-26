public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var routeStats: GitHubContracts2.Orgs.Insights.Api.RouteStats { get }
            var subjectStats: GitHubContracts2.Orgs.Insights.Api.SubjectStats { get }
            var summaryStats: GitHubContracts2.Orgs.Insights.Api.SummaryStats { get }
            var timeStats: GitHubContracts2.Orgs.Insights.Api.TimeStats { get }
            var userStats: GitHubContracts2.Orgs.Insights.Api.UserStats { get }
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api: HTTP.Interface {}
