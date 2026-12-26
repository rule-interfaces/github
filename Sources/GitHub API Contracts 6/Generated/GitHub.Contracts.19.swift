public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.InteractionLimits.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BypassList: BypassList.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.SimpleUser]
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Replace) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList: HTTP.Interface {}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "interaction-limits/pulls/bypass-list"
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "interaction-limits/pulls/bypass-list"
        HTTP.Body.json(GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Replace.self)
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "interaction-limits/pulls/bypass-list"
        HTTP.Body.json(GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request.Delete.self)
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList {
    public enum Request {}
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var users: [Swift.String]

        public init(users: [Swift.String]) {
            self.users = users
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var users: [Swift.String]

        public init(users: [Swift.String]) {
            self.users = users
        }
    }
}
