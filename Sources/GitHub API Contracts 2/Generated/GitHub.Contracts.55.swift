public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(
                org: Swift.String,
                userId: Swift.String,
                _ query: GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.ApiInsightsSummaryStats
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/summary-stats/users"
        \.userId
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Request.GetQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var maxTimestamp: Swift.String?

        public init(minTimestamp: Swift.String, maxTimestamp: Swift.String? = nil) {
            self.minTimestamp = minTimestamp
            self.maxTimestamp = maxTimestamp
        }
    }
}
