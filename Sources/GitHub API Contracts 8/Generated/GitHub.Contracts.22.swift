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

extension GitHubContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var hook: GitHubContracts8.App.Hook { get }
            var installationRequests: GitHubContracts8.App.InstallationRequests { get }
            var installations: GitHubContracts8.App.Installations { get }
            func get(_ query: GitHubContracts8.App.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Integration?
        }
    }
}

extension GitHubContracts8.App: HTTP.Interface {}

extension GitHubContracts8.App.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app"
        HTTP.Query.form(GitHubContracts8.App.Request.GetQuery.self)
    }
}

extension GitHubContracts8.App {
    public enum Request {}
}

extension GitHubContracts8.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientId: Swift.String?

        public init(clientId: Swift.String? = nil) {
            self.clientId = clientId
        }
    }
}
