public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.CodeScanning.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autofix: Autofix.Interface, Sendable {
        public protocol Interface {
            var commits: GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits { get }
            func get(owner: Swift.String, repo: Swift.String, alertNumber: Int64) async throws(GitHub.Failure) -> GitHub.CodeScanningAutofix
            func create(owner: Swift.String, repo: Swift.String, alertNumber: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CodeScanningAutofix>
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
        "autofix"
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
        "autofix"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.CodeScanningAutofix.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.CodeScanningAutofix.coder)), or: GitHub.Failure.refusal)
    }
}
