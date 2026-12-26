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

extension GitHubContracts8.App.Hook {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts8.App.Hook.Deliveries.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.HookDeliveryItem]
            func get(deliveryId: Int64) async throws(GitHub.Failure) -> GitHub.HookDelivery
            func attempts(deliveryId: Int64) async throws(GitHub.Failure) -> JSON
        }
    }
}

extension GitHubContracts8.App.Hook.Deliveries: HTTP.Interface {}

extension GitHubContracts8.App.Hook.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/hook/deliveries"
        HTTP.Query.form(GitHubContracts8.App.Hook.Deliveries.Request.ListQuery.self)
    }
}

extension GitHubContracts8.App.Hook.Deliveries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/hook/deliveries"
        \.deliveryId
    }
}

extension GitHubContracts8.App.Hook.Deliveries.Attempts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "app/hook/deliveries"
        \.deliveryId
        "attempts"
    }
}

extension GitHubContracts8.App.Hook.Deliveries {
    public enum Request {}
}

extension GitHubContracts8.App.Hook.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: Swift.String?
        public var status: GitHubContracts8.App.Hook.Deliveries.Request.ListQuery.Status?

        public init(perPage: Int64? = nil, cursor: Swift.String? = nil, status: GitHubContracts8.App.Hook.Deliveries.Request.ListQuery.Status? = nil) {
            self.perPage = perPage
            self.cursor = cursor
            self.status = status
        }
    }
}

extension GitHubContracts8.App.Hook.Deliveries.Request.ListQuery.Status {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.App.Hook.Deliveries.Request.ListQuery {
    public enum Status: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
    }
}
