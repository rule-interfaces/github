public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckSuites: CheckSuites.Interface, Sendable {
        public protocol Interface {
            var preferences: GitHubContracts5.Repos.CheckSuites.Preferences { get }
            var checkRuns: GitHubContracts5.Repos.CheckSuites.CheckRuns { get }
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.CheckSuites.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CheckSuite>
            func get(owner: Swift.String, repo: Swift.String, checkSuiteId: Int64) async throws(GitHub.Failure) -> GitHub.CheckSuite
            func rerequest(owner: Swift.String, repo: Swift.String, checkSuiteId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.CheckSuites: HTTP.Interface {}

extension GitHubContracts5.Repos.CheckSuites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "check-suites"
        HTTP.Body.json(GitHubContracts5.Repos.CheckSuites.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.CheckSuite.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.CheckSuite.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.CheckSuites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "check-suites"
        \.checkSuiteId
    }
}

extension GitHubContracts5.Repos.CheckSuites.Rerequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "check-suites"
        \.checkSuiteId
        "rerequest"
    }
}

extension GitHubContracts5.Repos.CheckSuites {
    public enum Request {}
}

extension GitHubContracts5.Repos.CheckSuites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var headSha: Swift.String

        public init(headSha: Swift.String) {
            self.headSha = headSha
        }
    }
}
