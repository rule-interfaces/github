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

extension GitHubContracts5.Repos.Codeowners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Errors: Errors.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts5.Repos.Codeowners.Errors.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.CodeownersErrors
        }
    }
}

extension GitHubContracts5.Repos.Codeowners.Errors: HTTP.Interface {}

extension GitHubContracts5.Repos.Codeowners.Errors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codeowners/errors"
        HTTP.Query.form(GitHubContracts5.Repos.Codeowners.Errors.Request.GetQuery.self)
    }
}

extension GitHubContracts5.Repos.Codeowners.Errors {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codeowners.Errors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?

        public init(ref: Swift.String? = nil) {
            self.ref = ref
        }
    }
}
