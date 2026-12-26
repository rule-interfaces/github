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

extension GitHubContracts8.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstallationRequests: InstallationRequests.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts8.App.InstallationRequests.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.IntegrationInstallationRequest]
        }
    }
}

extension GitHubContracts8.App.InstallationRequests: HTTP.Interface {}

extension GitHubContracts8.App.InstallationRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/installation-requests"
        HTTP.Query.form(GitHubContracts8.App.InstallationRequests.Request.ListQuery.self)
    }
}

extension GitHubContracts8.App.InstallationRequests {
    public enum Request {}
}

extension GitHubContracts8.App.InstallationRequests.Request {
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
