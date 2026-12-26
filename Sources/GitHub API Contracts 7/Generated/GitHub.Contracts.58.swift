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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.Topics.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Topic
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Topics.Request.Replace) async throws(GitHub.Failure) -> GitHub.Topic
        }
    }
}

extension GitHubContracts7.Repos.Topics: HTTP.Interface {}

extension GitHubContracts7.Repos.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "topics"
        HTTP.Query.form(GitHubContracts7.Repos.Topics.Request.GetQuery.self)
    }
}

extension GitHubContracts7.Repos.Topics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "topics"
        HTTP.Body.json(GitHubContracts7.Repos.Topics.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Topics {
    public enum Request {}
}

extension GitHubContracts7.Repos.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts7.Repos.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var names: [Swift.String]

        public init(names: [Swift.String]) {
            self.names = names
        }
    }
}
