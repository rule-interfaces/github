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
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var statuses: GitHubContracts5.Repos.Deployments.Statuses { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Deployments.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Deployments.Reply.ListHeaders, [GitHub.Deployment]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.Deployments.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.Deployments.Reply.CreateReply>
            func get(owner: Swift.String, repo: Swift.String, deploymentId: Int64) async throws(GitHub.Failure) -> GitHub.Deployment
            func delete(owner: Swift.String, repo: Swift.String, deploymentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Deployments: HTTP.Interface {}

extension GitHubContracts5.Repos.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "deployments"
        HTTP.Query.form(GitHubContracts5.Repos.Deployments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Deployments.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Deployment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Deployments.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Deployment].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "deployments"
        HTTP.Body.json(GitHubContracts5.Repos.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts5.Repos.Deployments.Reply.CreateReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts5.Repos.Deployments.Reply.CreateReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "deployments"
        \.deploymentId
    }
}

extension GitHubContracts5.Repos.Deployments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "deployments"
        \.deploymentId
    }
}

extension GitHubContracts5.Repos.Deployments {
    public enum Request {}
}

extension GitHubContracts5.Repos.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sha: Swift.String?
        public var ref: Swift.String?
        public var task: Swift.String?
        public var environment: Swift.String?
        public var perPage: Int64?
        public var page: Int64?

        public init(sha: Swift.String? = nil, ref: Swift.String? = nil, task: Swift.String? = nil, environment: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.sha = sha
            self.ref = ref
            self.task = task
            self.environment = environment
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var task: Swift.String?
        public var autoMerge: Bool?
        public var requiredContexts: [Swift.String]?
        public var payload: GitHubContracts5.Repos.Deployments.Request.Create.Payload?
        public var environment: Swift.String?
        public var description: Swift.String?
        public var transientEnvironment: Bool?
        public var productionEnvironment: Bool?

        public init(
            ref: Swift.String,
            task: Swift.String? = nil,
            autoMerge: Bool? = nil,
            requiredContexts: [Swift.String]? = nil,
            payload: GitHubContracts5.Repos.Deployments.Request.Create.Payload? = nil,
            environment: Swift.String? = nil,
            description: Swift.String? = nil,
            transientEnvironment: Bool? = nil,
            productionEnvironment: Bool? = nil
        ) {
            self.ref = ref
            self.task = task
            self.autoMerge = autoMerge
            self.requiredContexts = requiredContexts
            self.payload = payload
            self.environment = environment
            self.description = description
            self.transientEnvironment = transientEnvironment
            self.productionEnvironment = productionEnvironment
        }
    }
}

extension GitHubContracts5.Repos.Deployments {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Deployments.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccepted: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?

        public init(message: Swift.String? = nil) {
            self.message = message
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Reply {
    public enum CreateReply: Hashable, Sendable {
        case created(GitHub.Deployment)
        case accepted(GitHubContracts5.Repos.Deployments.Reply.CreateAccepted)
    }
}

extension GitHubContracts5.Repos.Deployments.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Deployments.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Deployments.Request.Create.Payload {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts5.Repos.Deployments.Request.Create {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(Swift.String)
        case other(JSON)
    }
}

extension GitHubContracts5.Repos.Deployments.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts5.Repos.Deployments.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(GitHub.Deployment.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(GitHubContracts5.Repos.Deployments.Reply.CreateAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts5.Repos.Deployments.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(GitHub.Deployment.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(GitHubContracts5.Repos.Deployments.Reply.CreateAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
