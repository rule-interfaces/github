import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Markdown: Markdown.Interface, Sendable {
        public protocol Interface {
            var raw: GitHubContracts9.Markdown.Raw { get }
            func create(_ request: GitHubContracts9.Markdown.Request.Create) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Markdown.Reply.CreateHeaders, Swift.String>
        }
    }
}

extension GitHubContracts9.Markdown: HTTP.Interface {}

extension GitHubContracts9.Markdown.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "markdown"
        HTTP.Body.json(GitHubContracts9.Markdown.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Markdown.Reply.CreateHeaders>, HTTP.Reply.Text>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Markdown.Reply.CreateHeaders.self), HTTP.Reply.Text()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Markdown {
    public enum Request {}
}

extension GitHubContracts9.Markdown.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: Swift.String
        public var mode: GitHubContracts9.Markdown.Request.Create.Mode?
        public var context: Swift.String?

        public init(text: Swift.String, mode: GitHubContracts9.Markdown.Request.Create.Mode? = nil, context: Swift.String? = nil) {
            self.text = text
            self.mode = mode
            self.context = context
        }
    }
}

extension GitHubContracts9.Markdown {
    public enum Reply {}
}

extension GitHubContracts9.Markdown.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLength: Swift.String?
        public var xCommonMarkerVersion: Swift.String?

        public init(contentLength: Swift.String? = nil, xCommonMarkerVersion: Swift.String? = nil) {
            self.contentLength = contentLength
            self.xCommonMarkerVersion = xCommonMarkerVersion
        }
    }
}

extension GitHubContracts9.Markdown.Request.Create.Mode {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "markdown": .markdown
            case "gfm": .gfm
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .markdown: "markdown"
        case .gfm: "gfm"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Markdown.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case markdown
        case gfm
        case other(Swift.String)
    }
}

extension GitHubContracts9.Markdown.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Content-Length", "X-CommonMarker-Version"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(contentLength: values.contentLength, xCommonMarkerVersion: values.xCommonMarkerVersion)
    }

    public var values: Values { .init(contentLength: contentLength, xCommonMarkerVersion: xCommonMarkerVersion) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Markdown.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Length")
        public var contentLength: Swift.String?
        @Named("X-CommonMarker-Version")
        public var xCommonMarkerVersion: Swift.String?

        public init(contentLength: Swift.String? = nil, xCommonMarkerVersion: Swift.String? = nil) {
            self.contentLength = contentLength
            self.xCommonMarkerVersion = xCommonMarkerVersion
        }
    }
}
