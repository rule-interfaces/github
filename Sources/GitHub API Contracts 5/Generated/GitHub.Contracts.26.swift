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

extension GitHubContracts5.Repos.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devcontainers: Devcontainers.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Codespaces.Devcontainers.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.Devcontainers.Reply.List
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.Devcontainers: HTTP.Interface {}

extension GitHubContracts5.Repos.Codespaces.Devcontainers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codespaces/devcontainers"
        HTTP.Query.form(GitHubContracts5.Repos.Codespaces.Devcontainers.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Codespaces.Devcontainers {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codespaces.Devcontainers.Request {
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

extension GitHubContracts5.Repos.Codespaces.Devcontainers {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Codespaces.Devcontainers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var devcontainers: [GitHubContracts5.Repos.Codespaces.Devcontainers.Reply.List.Devcontainers]

        public init(totalCount: Int64, devcontainers: [GitHubContracts5.Repos.Codespaces.Devcontainers.Reply.List.Devcontainers]) {
            self.totalCount = totalCount
            self.devcontainers = devcontainers
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.Devcontainers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Devcontainers: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var name: Swift.String?
        public var displayName: Swift.String?

        public init(path: Swift.String, name: Swift.String? = nil, displayName: Swift.String? = nil) {
            self.path = path
            self.name = name
            self.displayName = displayName
        }
    }
}
