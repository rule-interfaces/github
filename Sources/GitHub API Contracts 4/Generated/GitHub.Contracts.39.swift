import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                runId: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders, HTTP.Reply.Nothing>
            func delete(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Logs: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "logs"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders>, HTTP.Reply.Nothing>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Logs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "logs"
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Logs {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runs.Logs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
