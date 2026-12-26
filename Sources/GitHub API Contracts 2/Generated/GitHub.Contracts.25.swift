import Coder_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentExclusion: ContentExclusion.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> [Swift.String: [Swift.String]]
            func replace(
                org: Swift.String,
                _ request: [Swift.String: [GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody]]
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.ContentExclusion.Reply.Replace
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/content_exclusion"
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/content_exclusion"
        HTTP.Body.json([Swift.String: [GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody]].self)
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case ifAnyMatch(GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfAnyMatch)
        indirect case ifNoneMatch(GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfNoneMatch)
        case other(JSON)
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?

        public init(message: Swift.String? = nil) {
            self.message = message
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["ifAnyMatch"]) { return .ifAnyMatch(try GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfAnyMatch.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["ifNoneMatch"]) {
                    return .ifNoneMatch(try GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfNoneMatch.coder.parse(json: json))
                }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .ifAnyMatch(let value): try GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfAnyMatch.coder.json(value)
                case .ifNoneMatch(let value): try GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody.IfNoneMatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IfAnyMatch: Hashable, Sendable, JSON.Coded {
        @Named("ifAnyMatch")
        public var ifAnyMatch: [Swift.String]

        public init(ifAnyMatch: [Swift.String]) {
            self.ifAnyMatch = ifAnyMatch
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.ContentExclusion.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IfNoneMatch: Hashable, Sendable, JSON.Coded {
        @Named("ifNoneMatch")
        public var ifNoneMatch: [Swift.String]

        public init(ifNoneMatch: [Swift.String]) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}
