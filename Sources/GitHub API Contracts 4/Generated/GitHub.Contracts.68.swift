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

extension GitHubContracts4.Repos.Branches.Protection.Restrictions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> [GitHub.Integration?]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Create
            ) async throws(GitHub.Failure) -> [GitHub.Integration?]
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Replace
            ) async throws(GitHub.Failure) -> [GitHub.Integration?]
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Delete
            ) async throws(GitHub.Failure) -> [GitHub.Integration?]
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/apps"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/apps"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/apps"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/apps"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Delete.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var apps: [Swift.String]

        public init(apps: [Swift.String]) {
            self.apps = apps
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var apps: [Swift.String]

        public init(apps: [Swift.String]) {
            self.apps = apps
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var apps: [Swift.String]

        public init(apps: [Swift.String]) {
            self.apps = apps
        }
    }
}
