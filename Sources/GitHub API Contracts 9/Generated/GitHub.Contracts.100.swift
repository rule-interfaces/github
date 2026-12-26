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

extension GitHubContracts9.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Search.Issues.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts9.Search.Issues.Reply.List
        }
    }
}

extension GitHubContracts9.Search.Issues: HTTP.Interface {}

extension GitHubContracts9.Search.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "search/issues"
        HTTP.Query.form(GitHubContracts9.Search.Issues.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Search.Issues {
    public enum Request {}
}

extension GitHubContracts9.Search.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: Swift.String
        public var sort: GitHubContracts9.Search.Issues.Request.ListQuery.Sort?
        public var order: GitHubContracts9.Search.Issues.Request.ListQuery.Order?
        public var perPage: Int64?
        public var page: Int64?
        public var advancedSearch: Swift.String?
        public var searchType: GitHubContracts9.Search.Issues.Request.ListQuery.SearchType?

        public init(
            q: Swift.String,
            sort: GitHubContracts9.Search.Issues.Request.ListQuery.Sort? = nil,
            order: GitHubContracts9.Search.Issues.Request.ListQuery.Order? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            advancedSearch: Swift.String? = nil,
            searchType: GitHubContracts9.Search.Issues.Request.ListQuery.SearchType? = nil
        ) {
            self.q = q
            self.sort = sort
            self.order = order
            self.perPage = perPage
            self.page = page
            self.advancedSearch = advancedSearch
            self.searchType = searchType
        }
    }
}

extension GitHubContracts9.Search.Issues {
    public enum Reply {}
}

extension GitHubContracts9.Search.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var incompleteResults: Bool
        public var items: [GitHub.IssueSearchResultItem]
        public var searchType: GitHubContracts9.Search.Issues.Reply.List.SearchType
        public var lexicalFallbackReason: [GitHubContracts9.Search.Issues.Reply.List.LexicalFallbackReason]?

        public init(
            totalCount: Int64,
            incompleteResults: Bool,
            items: [GitHub.IssueSearchResultItem],
            searchType: GitHubContracts9.Search.Issues.Reply.List.SearchType,
            lexicalFallbackReason: [GitHubContracts9.Search.Issues.Reply.List.LexicalFallbackReason]? = nil
        ) {
            self.totalCount = totalCount
            self.incompleteResults = incompleteResults
            self.items = items
            self.searchType = searchType
            self.lexicalFallbackReason = lexicalFallbackReason
        }
    }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery.Order {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery.SearchType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case comments
        case reactions
        case reactionsPlusOne = "reactions-+1"
        case reactionsMinusOne = "reactions--1"
        case reactionsSmile = "reactions-smile"
        case reactionsThinkingFace = "reactions-thinking_face"
        case reactionsHeart = "reactions-heart"
        case reactionsTada = "reactions-tada"
        case interactions
        case created
        case updated
    }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery {
    public enum Order: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension GitHubContracts9.Search.Issues.Request.ListQuery {
    public enum SearchType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case semantic
        case hybrid
    }
}

extension GitHubContracts9.Search.Issues.Reply.List.SearchType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "lexical": .lexical
            case "semantic": .semantic
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .lexical: "lexical"
        case .semantic: "semantic"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Search.Issues.Reply.List.LexicalFallbackReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "no_text_terms": .noTextTerms
            case "quoted_text": .quotedText
            case "non_issue_target": .nonIssueTarget
            case "or_boolean_not_supported": .orBooleanNotSupported
            case "no_accessible_repos": .noAccessibleRepos
            case "server_error": .serverError
            case "only_non_semantic_fields_requested": .onlyNonSemanticFieldsRequested
            case "service_unavailable": .serviceUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .noTextTerms: "no_text_terms"
        case .quotedText: "quoted_text"
        case .nonIssueTarget: "non_issue_target"
        case .orBooleanNotSupported: "or_boolean_not_supported"
        case .noAccessibleRepos: "no_accessible_repos"
        case .serverError: "server_error"
        case .onlyNonSemanticFieldsRequested: "only_non_semantic_fields_requested"
        case .serviceUnavailable: "service_unavailable"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Search.Issues.Reply.List {
    public enum SearchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lexical
        case semantic
        case hybrid
        case other(Swift.String)
    }
}

extension GitHubContracts9.Search.Issues.Reply.List {
    public enum LexicalFallbackReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noTextTerms
        case quotedText
        case nonIssueTarget
        case orBooleanNotSupported
        case noAccessibleRepos
        case serverError
        case onlyNonSemanticFieldsRequested
        case serviceUnavailable
        case other(Swift.String)
    }
}
