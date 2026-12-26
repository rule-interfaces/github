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
    public struct SubjectStats: SubjectStats.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.SubjectStats.Reply.List]
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats: HTTP.Interface {}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "insights/api/subject-stats"
        HTTP.Query.form(GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var minTimestamp: Swift.String
        public var maxTimestamp: Swift.String?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Direction?
        public var sort: [GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Sort]?
        public var subjectNameSubstring: Swift.String?

        public init(
            minTimestamp: Swift.String,
            maxTimestamp: Swift.String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Direction? = nil,
            sort: [GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Sort]? = nil,
            subjectNameSubstring: Swift.String? = nil
        ) {
            self.minTimestamp = minTimestamp
            self.maxTimestamp = maxTimestamp
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.sort = sort
            self.subjectNameSubstring = subjectNameSubstring
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var subjectType: Swift.String?
        public var subjectName: Swift.String?
        public var subjectId: Int64?
        public var totalRequestCount: Int64?
        public var rateLimitedRequestCount: Int64?
        public var lastRateLimitedTimestamp: Swift.String?
        public var lastRequestTimestamp: Swift.String?

        public init(
            subjectType: Swift.String? = nil,
            subjectName: Swift.String? = nil,
            subjectId: Int64? = nil,
            totalRequestCount: Int64? = nil,
            rateLimitedRequestCount: Int64? = nil,
            lastRateLimitedTimestamp: Swift.String? = nil,
            lastRequestTimestamp: Swift.String? = nil
        ) {
            self.subjectType = subjectType
            self.subjectName = subjectName
            self.subjectId = subjectId
            self.totalRequestCount = totalRequestCount
            self.rateLimitedRequestCount = rateLimitedRequestCount
            self.lastRateLimitedTimestamp = lastRateLimitedTimestamp
            self.lastRequestTimestamp = lastRequestTimestamp
        }
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastRateLimitedTimestamp = "last_rate_limited_timestamp"
        case lastRequestTimestamp = "last_request_timestamp"
        case rateLimitedRequestCount = "rate_limited_request_count"
        case subjectName = "subject_name"
        case totalRequestCount = "total_request_count"
    }
}
