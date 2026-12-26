public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Insights.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeStats: TimeStats.Interface, Sendable {
        public protocol Interface {
            var users: GitHubContracts2.Orgs.Insights.Api.TimeStats.Users { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply.ListOrgQuery]
            func list(
                org: Swift.String,
                actorType: Swift.String,
                actorId: Int64,
                _ query: GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgActorTypeQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply.ListOrgActorType]
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/time-stats"
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgActorType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/insights/api/time-stats/users/{}")
        "orgs"
        \.org
        "insights/api/time-stats"
        \.actorType
        \.actorId
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgActorTypeQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOrgQuery: Hashable, Sendable, Form.Coded {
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

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOrgActorTypeQuery: Hashable, Sendable, Form.Coded {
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

extension GitHubContracts2.Orgs.Insights.Api.TimeStats {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrgQuery: Hashable, Sendable, JSON.Coded {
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

extension GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrgActorType: Hashable, Sendable, JSON.Coded {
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
