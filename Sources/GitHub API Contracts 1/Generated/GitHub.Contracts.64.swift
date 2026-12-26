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

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blocks: Blocks.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, _ query: GitHubContracts1.Orgs.Blocks.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.SimpleUser]
            func get(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
            func replace(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
            func delete(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Blocks: HTTP.Interface {}

extension GitHubContracts1.Orgs.Blocks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "blocks"
        HTTP.Query.form(GitHubContracts1.Orgs.Blocks.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Blocks.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "blocks"
        \.username
    }
}

extension GitHubContracts1.Orgs.Blocks.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "blocks"
        \.username
    }
}

extension GitHubContracts1.Orgs.Blocks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "blocks"
        \.username
    }
}

extension GitHubContracts1.Orgs.Blocks {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Blocks.Request {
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
