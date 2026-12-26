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

extension GitHubContracts6.Repos.Hooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                hookId: Int64,
                _ query: GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.HookDeliveryItem]
            func get(owner: Swift.String, repo: Swift.String, hookId: Int64, deliveryId: Int64) async throws(GitHub.Failure) -> GitHub.HookDelivery
            func attempts(owner: Swift.String, repo: Swift.String, hookId: Int64, deliveryId: Int64) async throws(GitHub.Failure) -> JSON
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Deliveries: HTTP.Interface {}

extension GitHubContracts6.Repos.Hooks.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        "deliveries"
        HTTP.Query.form(GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery.self)
    }
}

extension GitHubContracts6.Repos.Hooks.Deliveries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        "deliveries"
        \.deliveryId
    }
}

extension GitHubContracts6.Repos.Hooks.Deliveries.Attempts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        "deliveries"
        \.deliveryId
        "attempts"
    }
}

extension GitHubContracts6.Repos.Hooks.Deliveries {
    public enum Request {}
}

extension GitHubContracts6.Repos.Hooks.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: Swift.String?
        public var status: GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery.Status?

        public init(perPage: Int64? = nil, cursor: Swift.String? = nil, status: GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery.Status? = nil) {
            self.perPage = perPage
            self.cursor = cursor
            self.status = status
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery.Status {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery {
    public enum Status: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
    }
}
