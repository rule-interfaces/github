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
public import JSON
public import JSON_Macros

extension GitHubContracts9.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Search.Labels.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts9.Search.Labels.Reply.List
        }
    }
}

extension GitHubContracts9.Search.Labels: HTTP.Interface {}

extension GitHubContracts9.Search.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "search/labels"
        HTTP.Query.form(GitHubContracts9.Search.Labels.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Search.Labels {
    public enum Request {}
}

extension GitHubContracts9.Search.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var repositoryId: Int64
        public var q: Swift.String
        public var sort: GitHubContracts9.Search.Labels.Request.ListQuery.Sort?
        public var order: GitHubContracts9.Search.Labels.Request.ListQuery.Order?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            repositoryId: Int64,
            q: Swift.String,
            sort: GitHubContracts9.Search.Labels.Request.ListQuery.Sort? = nil,
            order: GitHubContracts9.Search.Labels.Request.ListQuery.Order? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.repositoryId = repositoryId
            self.q = q
            self.sort = sort
            self.order = order
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Search.Labels {
    public enum Reply {}
}

extension GitHubContracts9.Search.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var incompleteResults: Bool
        public var items: [GitHub.LabelSearchResultItem]

        public init(totalCount: Int64, incompleteResults: Bool, items: [GitHub.LabelSearchResultItem]) {
            self.totalCount = totalCount
            self.incompleteResults = incompleteResults
            self.items = items
        }
    }
}

extension GitHubContracts9.Search.Labels.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Labels.Request.ListQuery.Order {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Labels.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts9.Search.Labels.Request.ListQuery {
    public enum Order: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
