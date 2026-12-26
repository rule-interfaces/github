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

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct License: License.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts6.Repos.License.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.LicenseContent
        }
    }
}

extension GitHubContracts6.Repos.License: HTTP.Interface {}

extension GitHubContracts6.Repos.License.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "license"
        HTTP.Query.form(GitHubContracts6.Repos.License.Request.GetQuery.self)
    }
}

extension GitHubContracts6.Repos.License {
    public enum Request {}
}

extension GitHubContracts6.Repos.License.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?

        public init(ref: Swift.String? = nil) {
            self.ref = ref
        }
    }
}
