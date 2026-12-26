public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Search.Users.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts9.Search.Users.Reply.List
        }
    }
}

extension GitHubContracts9.Search.Users: HTTP.Interface {}

extension GitHubContracts9.Search.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "search/users"
        HTTP.Query.form(GitHubContracts9.Search.Users.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Search.Users {
    public enum Request {}
}

extension GitHubContracts9.Search.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: Swift.String
        public var sort: GitHubContracts9.Search.Users.Request.ListQuery.Sort?
        public var order: GitHubContracts9.Search.Users.Request.ListQuery.Order?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            q: Swift.String,
            sort: GitHubContracts9.Search.Users.Request.ListQuery.Sort? = nil,
            order: GitHubContracts9.Search.Users.Request.ListQuery.Order? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.q = q
            self.sort = sort
            self.order = order
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Search.Users {
    public enum Reply {}
}

extension GitHubContracts9.Search.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var incompleteResults: Bool
        public var items: [GitHub.UserSearchResultItem]

        public init(totalCount: Int64, incompleteResults: Bool, items: [GitHub.UserSearchResultItem]) {
            self.totalCount = totalCount
            self.incompleteResults = incompleteResults
            self.items = items
        }
    }
}

extension GitHubContracts9.Search.Users.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Users.Request.ListQuery.Order {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Users.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case followers
        case repositories
        case joined
    }
}

extension GitHubContracts9.Search.Users.Request.ListQuery {
    public enum Order: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
