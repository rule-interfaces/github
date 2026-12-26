public import Byte
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Octocat: Octocat.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GitHubContracts9.Octocat.Request.GetQuery) async throws(GitHub.Failure) -> [Byte]
        }
    }
}

extension GitHubContracts9.Octocat: HTTP.Interface {}

extension GitHubContracts9.Octocat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "octocat"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octocat-stream"))
        HTTP.Query.form(GitHubContracts9.Octocat.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "octocat-stream"), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Octocat {
    public enum Request {}
}

extension GitHubContracts9.Octocat.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var s: Swift.String?

        public init(s: Swift.String? = nil) {
            self.s = s
        }
    }
}
