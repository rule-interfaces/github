public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Campaigns.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders, [GitHub.CampaignSummary]>
            func create(org: Swift.String, _ request: GitHubContracts1.Orgs.Campaigns.Request.Create) async throws(GitHub.Failure) -> GitHub.CampaignSummary
            func get(org: Swift.String, campaignNumber: Int64) async throws(GitHub.Failure) -> GitHub.CampaignSummary
            func update(org: Swift.String, campaignNumber: Int64, _ request: GitHubContracts1.Orgs.Campaigns.Request.Update) async throws(GitHub.Failure) -> GitHub.CampaignSummary
            func delete(org: Swift.String, campaignNumber: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns: HTTP.Interface {}

extension GitHubContracts1.Orgs.Campaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "campaigns"
        HTTP.Query.form(GitHubContracts1.Orgs.Campaigns.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.CampaignSummary].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.CampaignSummary].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts1.Orgs.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "campaigns"
        HTTP.Body.json(GitHubContracts1.Orgs.Campaigns.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Campaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "campaigns"
        \.campaignNumber
    }
}

extension GitHubContracts1.Orgs.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "campaigns"
        \.campaignNumber
        HTTP.Body.json(GitHubContracts1.Orgs.Campaigns.Request.Update.self)
    }
}

extension GitHubContracts1.Orgs.Campaigns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "campaigns"
        \.campaignNumber
    }
}

extension GitHubContracts1.Orgs.Campaigns {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var direction: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Direction?
        public var state: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.State?
        public var sort: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Sort?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Direction? = nil,
            state: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.State? = nil,
            sort: GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Sort? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.state = state
            self.sort = sort
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var managers: [Swift.String]?
        public var teamManagers: [Swift.String]?
        public var contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var codeScanningAlerts: [GitHubContracts1.Orgs.Campaigns.Request.Create.CodeScanningAlerts]?
        public var generateIssues: Bool?

        public init(
            name: Swift.String,
            description: Swift.String,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            managers: [Swift.String]? = nil,
            teamManagers: [Swift.String]? = nil,
            contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            codeScanningAlerts: [GitHubContracts1.Orgs.Campaigns.Request.Create.CodeScanningAlerts]? = nil,
            generateIssues: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.endsAt = endsAt
            self.managers = managers
            self.teamManagers = teamManagers
            self.contactLink = contactLink
            self.codeScanningAlerts = codeScanningAlerts
            self.generateIssues = generateIssues
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var managers: [Swift.String]?
        public var teamManagers: [Swift.String]?
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var state: GitHubContracts1.Orgs.Campaigns.Request.Update.State?

        public init(
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            managers: [Swift.String]? = nil,
            teamManagers: [Swift.String]? = nil,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contactLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            state: GitHubContracts1.Orgs.Campaigns.Request.Update.State? = nil
        ) {
            self.name = name
            self.description = description
            self.managers = managers
            self.teamManagers = teamManagers
            self.endsAt = endsAt
            self.contactLink = contactLink
            self.state = state
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Campaigns.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case endsAt = "ends_at"
        case published
    }
}

extension GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Campaigns.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlerts: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64
        public var alertNumbers: [Int64]

        public init(repositoryId: Int64, alertNumbers: [Int64]) {
            self.repositoryId = repositoryId
            self.alertNumbers = alertNumbers
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Campaigns.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}
