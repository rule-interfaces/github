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

extension GitHubContracts2.Orgs.Insights.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RouteStats: RouteStats.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                actorType: Swift.String,
                actorId: Int64,
                _ query: GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.RouteStats.Reply.List]
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/route-stats"
        \.actorType
        \.actorId
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var maxTimestamp: Swift.String?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Direction?
        public var sort: [GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Sort]?
        public var apiRouteSubstring: Swift.String?

        public init(
            minTimestamp: Swift.String,
            maxTimestamp: Swift.String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Direction? = nil,
            sort: [GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Sort]? = nil,
            apiRouteSubstring: Swift.String? = nil
        ) {
            self.minTimestamp = minTimestamp
            self.maxTimestamp = maxTimestamp
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.sort = sort
            self.apiRouteSubstring = apiRouteSubstring
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var httpMethod: Swift.String?
        public var apiRoute: Swift.String?
        public var totalRequestCount: Int64?
        public var rateLimitedRequestCount: Int64?
        public var lastRateLimitedTimestamp: Swift.String?
        public var lastRequestTimestamp: Swift.String?

        public init(
            httpMethod: Swift.String? = nil,
            apiRoute: Swift.String? = nil,
            totalRequestCount: Int64? = nil,
            rateLimitedRequestCount: Int64? = nil,
            lastRateLimitedTimestamp: Swift.String? = nil,
            lastRequestTimestamp: Swift.String? = nil
        ) {
            self.httpMethod = httpMethod
            self.apiRoute = apiRoute
            self.totalRequestCount = totalRequestCount
            self.rateLimitedRequestCount = rateLimitedRequestCount
            self.lastRateLimitedTimestamp = lastRateLimitedTimestamp
            self.lastRequestTimestamp = lastRequestTimestamp
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastRateLimitedTimestamp = "last_rate_limited_timestamp"
        case lastRequestTimestamp = "last_request_timestamp"
        case rateLimitedRequestCount = "rate_limited_request_count"
        case httpMethod = "http_method"
        case apiRoute = "api_route"
        case totalRequestCount = "total_request_count"
    }
}
