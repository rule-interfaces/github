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
public import JSON_Macros

extension GitHubContracts5.Repos.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Codespaces.New.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Codespaces.New.Reply.Get
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.New: HTTP.Interface {}

extension GitHubContracts5.Repos.Codespaces.New.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "codespaces/new"
        HTTP.Query.form(GitHubContracts5.Repos.Codespaces.New.Request.GetQuery.self)
    }
}

extension GitHubContracts5.Repos.Codespaces.New {
    public enum Request {}
}

extension GitHubContracts5.Repos.Codespaces.New.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?
        public var clientIp: Swift.String?

        public init(ref: Swift.String? = nil, clientIp: Swift.String? = nil) {
            self.ref = ref
            self.clientIp = clientIp
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.New {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Codespaces.New.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var billableOwner: GitHub.SimpleUser?
        public var defaults: GitHubContracts5.Repos.Codespaces.New.Reply.Get.Defaults?

        public init(billableOwner: GitHub.SimpleUser? = nil, defaults: GitHubContracts5.Repos.Codespaces.New.Reply.Get.Defaults? = nil) {
            self.billableOwner = billableOwner
            self.defaults = defaults
        }
    }
}

extension GitHubContracts5.Repos.Codespaces.New.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var location: Swift.String
        public var devcontainerPath: Swift.String?

        public init(location: Swift.String, devcontainerPath: Swift.String? = nil) {
            self.location = location
            self.devcontainerPath = devcontainerPath
        }
    }
}
