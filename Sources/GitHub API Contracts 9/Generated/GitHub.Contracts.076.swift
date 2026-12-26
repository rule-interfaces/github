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

extension GitHubContracts9.Networks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts9.Networks.Events.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.Event]
        }
    }
}

extension GitHubContracts9.Networks.Events: HTTP.Interface {}

extension GitHubContracts9.Networks.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "networks"
        \.owner
        \.repo
        "events"
        HTTP.Query.form(GitHubContracts9.Networks.Events.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Networks.Events {
    public enum Request {}
}

extension GitHubContracts9.Networks.Events.Request {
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
