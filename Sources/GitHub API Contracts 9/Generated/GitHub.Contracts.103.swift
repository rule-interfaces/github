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
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Search.Topics.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts9.Search.Topics.Reply.List
        }
    }
}

extension GitHubContracts9.Search.Topics: HTTP.Interface {}

extension GitHubContracts9.Search.Topics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "search/topics"
        HTTP.Query.form(GitHubContracts9.Search.Topics.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Search.Topics {
    public enum Request {}
}

extension GitHubContracts9.Search.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: Swift.String
        public var perPage: Int64?
        public var page: Int64?

        public init(q: Swift.String, perPage: Int64? = nil, page: Int64? = nil) {
            self.q = q
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Search.Topics {
    public enum Reply {}
}

extension GitHubContracts9.Search.Topics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var incompleteResults: Bool
        public var items: [GitHub.TopicSearchResultItem]

        public init(totalCount: Int64, incompleteResults: Bool, items: [GitHub.TopicSearchResultItem]) {
            self.totalCount = totalCount
            self.incompleteResults = incompleteResults
            self.items = items
        }
    }
}
