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

extension GitHubContracts5.Repos.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Machines: Machines.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Codespaces.Machines.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.Machines.Reply.List
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.Machines: HTTP.Interface {}

extension GitHubContracts5.Repos.Codespaces.Machines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codespaces/machines"
        HTTP.Query.form(GitHubContracts5.Repos.Codespaces.Machines.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Codespaces.Machines {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codespaces.Machines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var location: Swift.String?
        public var clientIp: Swift.String?
        public var ref: Swift.String?

        public init(location: Swift.String? = nil, clientIp: Swift.String? = nil, ref: Swift.String? = nil) {
            self.location = location
            self.clientIp = clientIp
            self.ref = ref
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.Machines {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Codespaces.Machines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var machines: [GitHub.CodespaceMachine]

        public init(totalCount: Int64, machines: [GitHub.CodespaceMachine]) {
            self.totalCount = totalCount
            self.machines = machines
        }
    }
}
