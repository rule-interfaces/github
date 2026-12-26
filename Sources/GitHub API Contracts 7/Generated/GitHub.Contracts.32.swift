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
public import JSON

extension GitHubContracts7.Repos.SecretScanning.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ query: GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders, [GitHub.SecretScanningLocation]>
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/alerts"
        \.alertNumber
        "locations"
        HTTP.Query.form(GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SecretScanningLocation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SecretScanningLocation].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations {
    public enum Reply {}
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.SecretScanning.Alerts.Locations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
