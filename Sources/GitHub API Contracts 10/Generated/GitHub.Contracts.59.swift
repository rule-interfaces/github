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

extension GitHubContracts10.Users.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            func list(username: Swift.String, org: Swift.String, _ query: GitHubContracts10.Users.Events.Orgs.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.Event]
        }
    }
}

extension GitHubContracts10.Users.Events.Orgs: HTTP.Interface {}

extension GitHubContracts10.Users.Events.Orgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "events/orgs"
        \.org
        HTTP.Query.form(GitHubContracts10.Users.Events.Orgs.Request.ListQuery.self)
    }
}

extension GitHubContracts10.Users.Events.Orgs {
    public enum Request {}
}

extension GitHubContracts10.Users.Events.Orgs.Request {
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
