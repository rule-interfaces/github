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
import JSON

extension GitHubContracts5.Repos.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PermissionsCheck: PermissionsCheck.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Codespaces.PermissionsCheck.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.CodespacesPermissionsCheckForDevcontainer
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.PermissionsCheck: HTTP.Interface {}

extension GitHubContracts5.Repos.Codespaces.PermissionsCheck.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codespaces/permissions_check"
        HTTP.Query.form(GitHubContracts5.Repos.Codespaces.PermissionsCheck.Request.GetQuery.self)
    }
}

extension GitHubContracts5.Repos.Codespaces.PermissionsCheck {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codespaces.PermissionsCheck.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String
        public var devcontainerPath: Swift.String

        public init(ref: Swift.String, devcontainerPath: Swift.String) {
            self.ref = ref
            self.devcontainerPath = devcontainerPath
        }
    }
}
