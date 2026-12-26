public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgenticAutofixes: AgenticAutofixes.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Request.Create) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AgenticAutofixes: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "code-scanning/agentic-autofixes"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.AgenticAutofixes {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alertNumbers: [Int64]

        public init(alertNumbers: [Int64]) {
            self.alertNumbers = alertNumbers
        }
    }
}
