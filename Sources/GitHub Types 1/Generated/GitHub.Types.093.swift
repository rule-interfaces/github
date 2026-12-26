public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeQualitySetup: Hashable, Sendable, JSON.Coded {
        public var state: GitHub.CodeQualitySetup.State?
        public var languages: [GitHub.CodeQualitySetup.Languages]?
        public var runnerType: GitHub.CodeQualitySetup.RunnerType?
        public var runnerLabel: Swift.String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schedule: Swift.String?
        public var aiFindingsOption: GitHub.CodeQualitySetup.AiFindingsOption?

        public init(
            state: GitHub.CodeQualitySetup.State? = nil,
            languages: [GitHub.CodeQualitySetup.Languages]? = nil,
            runnerType: GitHub.CodeQualitySetup.RunnerType? = nil,
            runnerLabel: Swift.String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            schedule: Swift.String? = nil,
            aiFindingsOption: GitHub.CodeQualitySetup.AiFindingsOption? = nil
        ) {
            self.state = state
            self.languages = languages
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
            self.updatedAt = updatedAt
            self.schedule = schedule
            self.aiFindingsOption = aiFindingsOption
        }
    }
}

extension GitHub.CodeQualitySetup.State {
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

extension GitHub.CodeQualitySetup.Languages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "csharp": .csharp
            case "go": .go
            case "java-kotlin": .javaKotlin
            case "javascript-typescript": .javascriptTypescript
            case "python": .python
            case "ruby": .ruby
            case "rust": .rust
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
        case .rust: "rust"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeQualitySetup.RunnerType {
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

extension GitHub.CodeQualitySetup.AiFindingsOption {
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

extension GitHub.CodeQualitySetup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case notConfigured
        case other(Swift.String)
    }
}

extension GitHub.CodeQualitySetup {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csharp
        case go
        case javaKotlin
        case javascriptTypescript
        case python
        case ruby
        case rust
        case other(Swift.String)
    }
}

extension GitHub.CodeQualitySetup {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}

extension GitHub.CodeQualitySetup {
    public enum AiFindingsOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case onPush
        case other(Swift.String)
    }
}
