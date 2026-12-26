public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ request: GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningAutofixCommitsResponse
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
        "autofix/commits"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targetRef: Swift.String?
        public var message: Swift.String?

        public init(targetRef: Swift.String? = nil, message: Swift.String? = nil) {
            self.targetRef = targetRef
            self.message = message
        }
    }
}
