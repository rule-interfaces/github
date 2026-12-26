public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Machines: Machines.Interface, Sendable {
        public protocol Interface {
            func list(codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Machines.Reply.List
        }
    }
}

extension GitHubContracts10.User.Codespaces.Machines: HTTP.Interface {}

extension GitHubContracts10.User.Codespaces.Machines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user/codespaces/secrets/{}")
        "user/codespaces"
        \.codespaceName
        "machines"
    }
}

extension GitHubContracts10.User.Codespaces.Machines {
    public enum Reply {}
}

extension GitHubContracts10.User.Codespaces.Machines.Reply {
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
