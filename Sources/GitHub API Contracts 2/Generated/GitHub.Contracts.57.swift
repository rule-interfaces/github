public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Insights.Api.TimeStats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                userId: Swift.String,
                _ query: GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Reply.List]
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/time-stats/users"
        \.userId
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var timestampIncrement: Swift.String
        public var maxTimestamp: Swift.String?

        public init(minTimestamp: Swift.String, timestampIncrement: Swift.String, maxTimestamp: Swift.String? = nil) {
            self.minTimestamp = minTimestamp
            self.timestampIncrement = timestampIncrement
            self.maxTimestamp = maxTimestamp
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var timestamp: Swift.String?
        public var totalRequestCount: Int64?
        public var rateLimitedRequestCount: Int64?

        public init(timestamp: Swift.String? = nil, totalRequestCount: Int64? = nil, rateLimitedRequestCount: Int64? = nil) {
            self.timestamp = timestamp
            self.totalRequestCount = totalRequestCount
            self.rateLimitedRequestCount = rateLimitedRequestCount
        }
    }
}
