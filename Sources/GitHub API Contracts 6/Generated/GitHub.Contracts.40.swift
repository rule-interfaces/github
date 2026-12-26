import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubIssue: SubIssue.Interface, Sendable {
        public protocol Interface {
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.SubIssue.Request.Delete
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.SubIssue.Reply.DeleteHeaders, GitHub.Issue>
        }
    }
}

extension GitHubContracts6.Repos.Issues.SubIssue: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.SubIssue.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "sub_issue"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.SubIssue.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.SubIssue.Reply.DeleteHeaders>, HTTP.Reply.JSON<GitHub.Issue.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.SubIssue.Reply.DeleteHeaders.self), HTTP.Reply.JSON(GitHub.Issue.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.SubIssue {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.SubIssue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var subIssueId: Int64

        public init(subIssueId: Int64) {
            self.subIssueId = subIssueId
        }
    }
}

extension GitHubContracts6.Repos.Issues.SubIssue {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.SubIssue.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Issues.SubIssue.Reply.DeleteHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.SubIssue.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
