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

extension GitHubContracts1.Orgs.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders, [GitHub.CodeScanningOrganizationAlertItems]>
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts: HTTP.Interface {}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "code-scanning/alerts"
        HTTP.Query.form(GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.CodeScanningOrganizationAlertItems].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.CodeScanningOrganizationAlertItems].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts {
    public enum Request {}
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var toolName: Swift.String?
        public var toolGuid: Swift.String?
        public var before: Swift.String?
        public var after: Swift.String?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Direction?
        public var state: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.State?
        public var sort: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Sort?
        public var severity: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Severity?
        public var assignees: Swift.String?

        public init(
            toolName: Swift.String? = nil,
            toolGuid: Swift.String? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Direction? = nil,
            state: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.State? = nil,
            sort: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Sort? = nil,
            severity: GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Severity? = nil,
            assignees: Swift.String? = nil
        ) {
            self.toolName = toolName
            self.toolGuid = toolGuid
            self.before = before
            self.after = after
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.state = state
            self.sort = sort
            self.severity = severity
            self.assignees = assignees
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery.Severity {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case dismissed
        case fixed
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Request.ListQuery {
    public enum Severity: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case warning
        case note
        case error
    }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.CodeScanning.Alerts.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
