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

extension GitHubContracts5.Repos.CodeQuality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Setup: Setup.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeQualitySetup
            func update(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply>
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeQuality.Setup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-quality/setup"
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "code-quality/setup"
        HTTP.Body.json(GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.State?
        public var runnerType: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.RunnerType?
        public var runnerLabel: Swift.String?
        public var languages: [GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.Languages]?
        public var aiFindingsOption: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.AiFindingsOption?

        public init(
            state: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.State? = nil,
            runnerType: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.RunnerType? = nil,
            runnerLabel: Swift.String? = nil,
            languages: [GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.Languages]? = nil,
            aiFindingsOption: GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.AiFindingsOption? = nil
        ) {
            self.state = state
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
            self.languages = languages
            self.aiFindingsOption = aiFindingsOption
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup {
    public enum Reply {}
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok
        case accepted(GitHub.CodeQualitySetupUpdateResponse)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.State {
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

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.RunnerType {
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

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.Languages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "csharp": .csharp
            case "go": .go
            case "java-kotlin": .javaKotlin
            case "javascript-typescript": .javascriptTypescript
            case "python": .python
            case "ruby": .ruby
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .csharp: "csharp"
        case .go: "go"
        case .javaKotlin: "java-kotlin"
        case .javascriptTypescript: "javascript-typescript"
        case .python: "python"
        case .ruby: "ruby"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update.AiFindingsOption {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "on_push": .onPush
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .onPush: "on_push"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case notConfigured
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csharp
        case go
        case javaKotlin
        case javascriptTypescript
        case python
        case ruby
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Request.Update {
    public enum AiFindingsOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case onPush
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok
                case 202: .accepted(try HTTP.Reply.JSON(GitHub.CodeQualitySetupUpdateResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts5.Repos.CodeQuality.Setup.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok, 200): break
                case (.accepted(let value), 202): try HTTP.Reply.JSON(GitHub.CodeQualitySetupUpdateResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
