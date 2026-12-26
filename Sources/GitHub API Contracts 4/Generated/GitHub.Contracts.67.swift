public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Branches.Protection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequiredStatusChecks: RequiredStatusChecks.Interface, Sendable {
        public protocol Interface {
            var contexts: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts { get }
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.StatusCheckPolicy
            func update(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.StatusCheckPolicy
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_status_checks"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_status_checks"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_status_checks"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var strict: Bool?
        public var contexts: [Swift.String]?
        public var checks: [GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update.Checks]?

        public init(strict: Bool? = nil, contexts: [Swift.String]? = nil, checks: [GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update.Checks]? = nil) {
            self.strict = strict
            self.contexts = contexts
            self.checks = checks
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var context: Swift.String
        public var appId: Int64?

        public init(context: Swift.String, appId: Int64? = nil) {
            self.context = context
            self.appId = appId
        }
    }
}
