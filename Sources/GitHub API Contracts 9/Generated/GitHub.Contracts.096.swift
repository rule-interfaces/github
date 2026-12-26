import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimit: RateLimit.Interface, Sendable {
        public protocol Interface {
            func get() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.RateLimit.Reply.GetHeaders, GitHub.RateLimitOverview>
        }
    }
}

extension GitHubContracts9.RateLimit: HTTP.Interface {}

extension GitHubContracts9.RateLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rate_limit"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.RateLimit.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.RateLimitOverview.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.RateLimit.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.RateLimitOverview.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.RateLimit {
    public enum Reply {}
}

extension GitHubContracts9.RateLimit.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: Int64?
        public var xRateLimitRemaining: Int64?
        public var xRateLimitReset: Int64?

        public init(xRateLimitLimit: Int64? = nil, xRateLimitRemaining: Int64? = nil, xRateLimitReset: Int64? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitReset = xRateLimitReset
        }
    }
}

extension GitHubContracts9.RateLimit.Reply.GetHeaders {
    public static var names: [Swift.String] { ["X-RateLimit-Limit", "X-RateLimit-Remaining", "X-RateLimit-Reset"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitReset: values.xRateLimitReset)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitReset: xRateLimitReset) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.RateLimit.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-RateLimit-Limit")
        public var xRateLimitLimit: Int64?
        @Named("X-RateLimit-Remaining")
        public var xRateLimitRemaining: Int64?
        @Named("X-RateLimit-Reset")
        public var xRateLimitReset: Int64?

        public init(xRateLimitLimit: Int64? = nil, xRateLimitRemaining: Int64? = nil, xRateLimitReset: Int64? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitReset = xRateLimitReset
        }
    }
}
