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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blocks: Blocks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts10.User.Blocks.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.SimpleUser]
            func get(username: Swift.String) async throws(GitHub.Failure)
            func replace(username: Swift.String) async throws(GitHub.Failure)
            func delete(username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Blocks: HTTP.Interface {}

extension GitHubContracts10.User.Blocks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/blocks"
        HTTP.Query.form(GitHubContracts10.User.Blocks.Request.ListQuery.self)
    }
}

extension GitHubContracts10.User.Blocks.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/blocks"
        \.username
    }
}

extension GitHubContracts10.User.Blocks.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/blocks"
        \.username
    }
}

extension GitHubContracts10.User.Blocks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/blocks"
        \.username
    }
}

extension GitHubContracts10.User.Blocks {
    public enum Request {}
}

extension GitHubContracts10.User.Blocks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}
