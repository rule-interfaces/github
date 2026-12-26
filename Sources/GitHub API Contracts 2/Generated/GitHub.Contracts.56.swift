public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts2.Orgs.Insights.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SummaryStats: SummaryStats.Interface, Sendable {
        public protocol Interface {
            var users: GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users { get }
            func get(org: Swift.String, _ query: GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request.GetOrgQuery) async throws(GitHub.Failure) -> GitHub.ApiInsightsSummaryStats
            func get(
                org: Swift.String,
                actorType: Swift.String,
                actorId: Int64,
                _ query: GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request.GetOrgActorTypeQuery
            ) async throws(GitHub.Failure) -> GitHub.ApiInsightsSummaryStats
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/summary-stats"
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request.GetOrgQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgActorType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/insights/api/summary-stats/users/{}")
        "orgs"
        \.org
        "insights/api/summary-stats"
        \.actorType
        \.actorId
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request.GetOrgActorTypeQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOrgQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var maxTimestamp: Swift.String?

        public init(minTimestamp: Swift.String, maxTimestamp: Swift.String? = nil) {
            self.minTimestamp = minTimestamp
            self.maxTimestamp = maxTimestamp
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOrgActorTypeQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var maxTimestamp: Swift.String?

        public init(minTimestamp: Swift.String, maxTimestamp: Swift.String? = nil) {
            self.minTimestamp = minTimestamp
            self.maxTimestamp = maxTimestamp
        }
    }
}
