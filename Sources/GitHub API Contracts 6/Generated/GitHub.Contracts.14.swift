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
public import JSON_Macros

extension GitHubContracts6.Repos.Import {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authors: Authors.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts6.Repos.Import.Authors.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.PorterAuthor]
            func update(owner: Swift.String, repo: Swift.String, authorId: Int64, _ request: GitHubContracts6.Repos.Import.Authors.Request.Update) async throws(GitHub.Failure) -> GitHub.PorterAuthor
        }
    }
}

extension GitHubContracts6.Repos.Import.Authors: HTTP.Interface {}

extension GitHubContracts6.Repos.Import.Authors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "import/authors"
        HTTP.Query.form(GitHubContracts6.Repos.Import.Authors.Request.ListQuery.self)
    }
}

extension GitHubContracts6.Repos.Import.Authors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "import/authors"
        \.authorId
        HTTP.Body.json(GitHubContracts6.Repos.Import.Authors.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Import.Authors {
    public enum Request {}
}

extension GitHubContracts6.Repos.Import.Authors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Int64?

        public init(since: Int64? = nil) {
            self.since = since
        }
    }
}

extension GitHubContracts6.Repos.Import.Authors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Swift.String?
        public var name: Swift.String?

        public init(email: Swift.String? = nil, name: Swift.String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
