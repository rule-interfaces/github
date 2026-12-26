public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultSetup: DefaultSetup.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeScanningDefaultSetup
            func update(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply>
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/default-setup"
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "code-scanning/default-setup"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.State?
        public var runnerType: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.RunnerType?
        public var runnerLabel: Swift.String?
        public var querySuite: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.QuerySuite?
        public var threatModel: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.ThreatModel?
        public var languages: [GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.Languages]?

        public init(
            state: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.State? = nil,
            runnerType: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.RunnerType? = nil,
            runnerLabel: Swift.String? = nil,
            querySuite: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.QuerySuite? = nil,
            threatModel: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.ThreatModel? = nil,
            languages: [GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.Languages]? = nil
        ) {
            self.state = state
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
            self.querySuite = querySuite
            self.threatModel = threatModel
            self.languages = languages
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup {
    public enum Reply {}
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok
        case accepted(GitHub.CodeScanningDefaultSetupUpdateResponse)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "not-configured": .notConfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .configured: "configured"
        case .notConfigured: "not-configured"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.RunnerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "labeled": .labeled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .standard: "standard"
        case .labeled: "labeled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.QuerySuite {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "extended": .extended
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`default`: "default"
        case .extended: "extended"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.ThreatModel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "remote": .remote
            case "remote_and_local": .remoteAndLocal
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .remote: "remote"
        case .remoteAndLocal: "remote_and_local"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update.Languages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "actions": .actions
            case "c-cpp": .cCpp
            case "csharp": .csharp
            case "go": .go
            case "java-kotlin": .javaKotlin
            case "javascript-typescript": .javascriptTypescript
            case "python": .python
            case "ruby": .ruby
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .actions: "actions"
        case .cCpp: "c-cpp"
        case .csharp: "csharp"
        case .go: "go"
        case .javaKotlin: "java-kotlin"
        case .javascriptTypescript: "javascript-typescript"
        case .python: "python"
        case .ruby: "ruby"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case notConfigured
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update {
    public enum QuerySuite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case extended
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update {
    public enum ThreatModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case remote
        case remoteAndLocal
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Request.Update {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actions
        case cCpp
        case csharp
        case go
        case javaKotlin
        case javascriptTypescript
        case python
        case ruby
        case swift
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok
                case 202: .accepted(try HTTP.Reply.JSON(GitHub.CodeScanningDefaultSetupUpdateResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts5.Repos.CodeScanning.DefaultSetup.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok, 200): break
                case (.accepted(let value), 202): try HTTP.Reply.JSON(GitHub.CodeScanningDefaultSetupUpdateResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
