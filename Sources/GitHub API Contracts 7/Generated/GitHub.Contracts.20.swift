public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Readme: Readme.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.Readme.Request.GetOwnerRepoQuery) async throws(GitHub.Failure) -> GitHub.ContentFile
            func get(owner: Swift.String, repo: Swift.String, dir: Swift.String, _ query: GitHubContracts7.Repos.Readme.Request.GetOwnerRepoDirQuery) async throws(GitHub.Failure) -> GitHub.ContentFile
        }
    }
}

extension GitHubContracts7.Repos.Readme: HTTP.Interface {}

extension GitHubContracts7.Repos.Readme.GetOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "readme"
        HTTP.Query.form(GitHubContracts7.Repos.Readme.Request.GetOwnerRepoQuery.self)
    }
}

extension GitHubContracts7.Repos.Readme.GetOwnerRepoDir: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "readme"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts7.Repos.Readme.Request.GetOwnerRepoDirQuery.self)
    }
}

extension GitHubContracts7.Repos.Readme {
    public enum Request {}
}

extension GitHubContracts7.Repos.Readme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?

        public init(ref: Swift.String? = nil) {
            self.ref = ref
        }
    }
}

extension GitHubContracts7.Repos.Readme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOwnerRepoDirQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?

        public init(ref: Swift.String? = nil) {
            self.ref = ref
        }
    }
}
