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
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedRunners: HostedRunners.Interface, Sendable {
        public protocol Interface {
            var images: GitHubContracts1.Orgs.Actions.HostedRunners.Images { get }
            var limits: GitHubContracts1.Orgs.Actions.HostedRunners.Limits { get }
            var machineSizes: GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes { get }
            var platforms: GitHubContracts1.Orgs.Actions.HostedRunners.Platforms { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Actions.HostedRunners.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders, GitHubContracts1.Orgs.Actions.HostedRunners.Reply.List>
            func create(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner
            func get(
                org: Swift.String,
                hostedRunnerId: Int64
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders, GitHub.ActionsHostedRunner>
            func update(org: Swift.String, hostedRunnerId: Int64, _ request: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner
            func delete(org: Swift.String, hostedRunnerId: Int64) async throws(GitHub.Failure) -> GitHub.ActionsHostedRunner
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.HostedRunners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/hosted-runners"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.HostedRunners.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts1.Orgs.Actions.HostedRunners.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts1.Orgs.Actions.HostedRunners.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/hosted-runners"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/actions/hosted-runners/limits", "orgs/{}/actions/hosted-runners/machine-sizes", "orgs/{}/actions/hosted-runners/platforms")
        "orgs"
        \.org
        "actions/hosted-runners"
        \.hostedRunnerId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.ActionsHostedRunner.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.ActionsHostedRunner.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "actions/hosted-runners"
        \.hostedRunnerId
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update.self)
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/hosted-runners"
        \.hostedRunnerId
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var image: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image
        public var size: Swift.String
        public var runnerGroupId: Int64
        public var maximumRunners: Int64?
        public var enableStaticIp: Bool?
        public var imageGen: Bool?

        public init(
            name: Swift.String,
            image: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image,
            size: Swift.String,
            runnerGroupId: Int64,
            maximumRunners: Int64? = nil,
            enableStaticIp: Bool? = nil,
            imageGen: Bool? = nil
        ) {
            self.name = name
            self.image = image
            self.size = size
            self.runnerGroupId = runnerGroupId
            self.maximumRunners = maximumRunners
            self.enableStaticIp = enableStaticIp
            self.imageGen = imageGen
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var runnerGroupId: Int64?
        public var maximumRunners: Int64?
        public var enableStaticIp: Bool?
        public var size: Swift.String?
        public var imageSource: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update.ImageSource?
        public var imageId: Swift.String?
        public var imageVersion: Swift.String?
        public var imageGen: Bool?

        public init(
            name: Swift.String? = nil,
            runnerGroupId: Int64? = nil,
            maximumRunners: Int64? = nil,
            enableStaticIp: Bool? = nil,
            size: Swift.String? = nil,
            imageSource: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update.ImageSource? = nil,
            imageId: Swift.String? = nil,
            imageVersion: Swift.String? = nil,
            imageGen: Bool? = nil
        ) {
            self.name = name
            self.runnerGroupId = runnerGroupId
            self.maximumRunners = maximumRunners
            self.enableStaticIp = enableStaticIp
            self.size = size
            self.imageSource = imageSource
            self.imageId = imageId
            self.imageVersion = imageVersion
            self.imageGen = imageGen
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var runners: [GitHub.ActionsHostedRunner]

        public init(totalCount: Int64, runners: [GitHub.ActionsHostedRunner]) {
            self.totalCount = totalCount
            self.runners = runners
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image.Source {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "github": .github
            case "partner": .partner
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .github: "github"
        case .partner: "partner"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case partner
        case custom
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?
        public var source: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image.Source?
        public var version: Swift.String?

        public init(id: Swift.String? = nil, source: GitHubContracts1.Orgs.Actions.HostedRunners.Request.Create.Image.Source? = nil, version: Swift.String? = nil) {
            self.id = id
            self.source = source
            self.version = version
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update.ImageSource {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "github": .github
            case "partner": .partner
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .github: "github"
        case .partner: "partner"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.HostedRunners.Request.Update {
    public enum ImageSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case partner
        case custom
        case other(Swift.String)
    }
}
