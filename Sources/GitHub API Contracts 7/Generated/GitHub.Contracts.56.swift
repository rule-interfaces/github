public import Byte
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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tarball: Tarball.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, ref: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Tarball.Reply.GetHeaders, [Byte]?>
        }
    }
}

extension GitHubContracts7.Repos.Tarball: HTTP.Interface {}

extension GitHubContracts7.Repos.Tarball.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "tarball"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-gzip"))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.Tarball.Reply.GetHeaders>, HTTP.Reply.Followed<HTTP.Reply.Octets>>, GitHub.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.Tarball.Reply.GetHeaders.self), HTTP.Reply.Followed(HTTP.Reply.Octets(type: "application", subtype: "x-gzip")), redirects: true),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.Tarball {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Tarball.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts7.Repos.Tarball.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.Tarball.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
