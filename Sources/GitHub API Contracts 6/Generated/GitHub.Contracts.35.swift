import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Labels.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders, [GitHub.Label]>
            func create(owner: Swift.String, repo: Swift.String, issueNumber: Int64, _ request: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody) async throws(GitHub.Failure) -> [GitHub.Label]
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody
            ) async throws(GitHub.Failure) -> [GitHub.Label]
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64, name: Swift.String) async throws(GitHub.Failure) -> [GitHub.Label]
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "labels"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Labels.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Label].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Label].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "labels"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.self)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "labels"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.self)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumber: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "labels"
    }
}

extension GitHubContracts6.Repos.Issues.Labels.DeleteOwnerRepoIssueNumberName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}/pin")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "labels"
        \.name
    }
}

extension GitHubContracts6.Repos.Issues.Labels {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Labels.Request {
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

extension GitHubContracts6.Repos.Issues.Labels.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object)
        indirect case textList([Swift.String])
        indirect case objectList([GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList])
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object)
        indirect case textList([Swift.String])
        indirect case object2(GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2)
        indirect case objectList([GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.ObjectList])
        indirect case text(Swift.String)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Labels {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Labels.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["name"]) { return .object(try GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object.Confidence?

        public init(
            name: Swift.String,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object.Confidence? = nil
        ) {
            self.name = name
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object {
    public enum Labels: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(Swift.String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.coder.json(value)
                case .textList(let value): try JSON.Array(Swift.String.coder).json(value)
                case .objectList(let value): try JSON.Array(GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var labels: [GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels]?

        public init(labels: [GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.Object.Labels]? = nil) {
            self.labels = labels
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList.Confidence?

        public init(name: Swift.String, rationale: Swift.String? = nil, suggest: Bool? = nil, confidence: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody.ObjectList.Confidence? = nil) {
            self.name = name
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String

        public init(name: Swift.String) {
            self.name = name
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(Swift.String.coder).parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object2(try GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2.coder.parse(json: json)) }
                if json.isArray { return .objectList(try JSON.Array(GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.ObjectList.coder).parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object.coder.json(value)
                case .textList(let value): try JSON.Array(Swift.String.coder).json(value)
                case .object2(let value): try GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2.coder.json(value)
                case .objectList(let value): try JSON.Array(GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.ObjectList.coder).json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var labels: [Swift.String]?

        public init(labels: [Swift.String]? = nil) {
            self.labels = labels
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var labels: [GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2.Labels]?

        public init(labels: [GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody.Object2.Labels]? = nil) {
            self.labels = labels
        }
    }
}

extension GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String

        public init(name: Swift.String) {
            self.name = name
        }
    }
}
