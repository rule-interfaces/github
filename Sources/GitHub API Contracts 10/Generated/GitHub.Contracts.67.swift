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
import JSON

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installation: Installation.Interface, Sendable {
        public protocol Interface {
            func get(username: Swift.String, _ query: GitHubContracts10.Users.Installation.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Installation
        }
    }
}

extension GitHubContracts10.Users.Installation: HTTP.Interface {}

extension GitHubContracts10.Users.Installation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "installation"
        HTTP.Query.form(GitHubContracts10.Users.Installation.Request.GetQuery.self)
    }
}

extension GitHubContracts10.Users.Installation {
    public enum Request {}
}

extension GitHubContracts10.Users.Installation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientId: Swift.String?

        public init(clientId: Swift.String? = nil) {
            self.clientId = clientId
        }
    }
}
