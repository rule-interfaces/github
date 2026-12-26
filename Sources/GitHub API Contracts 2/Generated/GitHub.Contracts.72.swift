public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codespaces: Codespaces.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                username: Swift.String,
                _ query: GitHubContracts2.Orgs.Members.Codespaces.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Members.Codespaces.Reply.List
            func delete(org: Swift.String, username: Swift.String, codespaceName: Swift.String) async throws(GitHub.Failure) -> JSON
            func stop(org: Swift.String, username: Swift.String, codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHub.Codespace
        }
    }
}

extension GitHubContracts2.Orgs.Members.Codespaces: HTTP.Interface {}

extension GitHubContracts2.Orgs.Members.Codespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "members"
        \.username
        "codespaces"
        HTTP.Query.form(GitHubContracts2.Orgs.Members.Codespaces.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Members.Codespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "members"
        \.username
        "codespaces"
        \.codespaceName
    }
}

extension GitHubContracts2.Orgs.Members.Codespaces.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "members"
        \.username
        "codespaces"
        \.codespaceName
        "stop"
    }
}

extension GitHubContracts2.Orgs.Members.Codespaces {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Members.Codespaces.Request {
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

extension GitHubContracts2.Orgs.Members.Codespaces {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Members.Codespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var codespaces: [GitHub.Codespace]

        public init(totalCount: Int64, codespaces: [GitHub.Codespace]) {
            self.totalCount = totalCount
            self.codespaces = codespaces
        }
    }
}
