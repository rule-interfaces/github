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

extension GitHubContracts3.Orgs.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders, [GitHub.OrganizationSecretScanningAlert]>
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "secret-scanning/alerts"
        HTTP.Query.form(GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrganizationSecretScanningAlert].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrganizationSecretScanningAlert].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts {
    public enum Request {}
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.State?
        public var secretType: Swift.String?
        public var excludeSecretTypes: Swift.String?
        public var excludeProviders: Swift.String?
        public var providers: Swift.String?
        public var resolution: Swift.String?
        public var assignee: Swift.String?
        public var sort: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Sort?
        public var direction: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var validity: Swift.String?
        public var isPubliclyLeaked: Bool?
        public var isMultiRepo: Bool?
        public var hideSecret: Bool?
        public var isBypassed: Bool?
        public var includedMetadata: Swift.String?
        public var ownerEmailHash: Swift.String?

        public init(
            state: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.State? = nil,
            secretType: Swift.String? = nil,
            excludeSecretTypes: Swift.String? = nil,
            excludeProviders: Swift.String? = nil,
            providers: Swift.String? = nil,
            resolution: Swift.String? = nil,
            assignee: Swift.String? = nil,
            sort: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            validity: Swift.String? = nil,
            isPubliclyLeaked: Bool? = nil,
            isMultiRepo: Bool? = nil,
            hideSecret: Bool? = nil,
            isBypassed: Bool? = nil,
            includedMetadata: Swift.String? = nil,
            ownerEmailHash: Swift.String? = nil
        ) {
            self.state = state
            self.secretType = secretType
            self.excludeSecretTypes = excludeSecretTypes
            self.excludeProviders = excludeProviders
            self.providers = providers
            self.resolution = resolution
            self.assignee = assignee
            self.sort = sort
            self.direction = direction
            self.page = page
            self.perPage = perPage
            self.before = before
            self.after = after
            self.validity = validity
            self.isPubliclyLeaked = isPubliclyLeaked
            self.isMultiRepo = isMultiRepo
            self.hideSecret = hideSecret
            self.isBypassed = isBypassed
            self.includedMetadata = includedMetadata
            self.ownerEmailHash = ownerEmailHash
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case resolved
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.SecretScanning.Alerts.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
