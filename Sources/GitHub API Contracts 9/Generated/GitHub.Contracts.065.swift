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

extension GitHubContracts9.Markdown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Markdown.Raw.Reply.CreateHeaders, Swift.String>
        }
    }
}

extension GitHubContracts9.Markdown.Raw: HTTP.Interface {}

extension GitHubContracts9.Markdown.Raw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "markdown/raw"
        HTTP.Body.Coded(HTTP.Body.Text())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Markdown.Raw.Reply.CreateHeaders>, HTTP.Reply.Text>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Markdown.Raw.Reply.CreateHeaders.self), HTTP.Reply.Text()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Markdown.Raw {
    public enum Reply {}
}

extension GitHubContracts9.Markdown.Raw.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xCommonMarkerVersion: Swift.String?

        public init(xCommonMarkerVersion: Swift.String? = nil) {
            self.xCommonMarkerVersion = xCommonMarkerVersion
        }
    }
}

extension GitHubContracts9.Markdown.Raw.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["X-CommonMarker-Version"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(xCommonMarkerVersion: values.xCommonMarkerVersion)
    }

    public var values: Values { .init(xCommonMarkerVersion: xCommonMarkerVersion) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Markdown.Raw.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-CommonMarker-Version")
        public var xCommonMarkerVersion: Swift.String?

        public init(xCommonMarkerVersion: Swift.String? = nil) {
            self.xCommonMarkerVersion = xCommonMarkerVersion
        }
    }
}
