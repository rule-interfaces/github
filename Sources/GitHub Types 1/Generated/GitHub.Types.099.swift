public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningDefaultSetup: Hashable, Sendable, JSON.Coded {
        public var state: GitHub.CodeScanningDefaultSetup.State?
        public var languages: [GitHub.CodeScanningDefaultSetup.Languages]?
        public var runnerType: GitHub.CodeScanningDefaultSetup.RunnerType?
        public var runnerLabel: Swift.String?
        public var querySuite: GitHub.CodeScanningDefaultSetup.QuerySuite?
        public var threatModel: GitHub.CodeScanningDefaultSetup.ThreatModel?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schedule: Swift.String?

        public init(
            state: GitHub.CodeScanningDefaultSetup.State? = nil,
            languages: [GitHub.CodeScanningDefaultSetup.Languages]? = nil,
            runnerType: GitHub.CodeScanningDefaultSetup.RunnerType? = nil,
            runnerLabel: Swift.String? = nil,
            querySuite: GitHub.CodeScanningDefaultSetup.QuerySuite? = nil,
            threatModel: GitHub.CodeScanningDefaultSetup.ThreatModel? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            schedule: Swift.String? = nil
        ) {
            self.state = state
            self.languages = languages
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
            self.querySuite = querySuite
            self.threatModel = threatModel
            self.updatedAt = updatedAt
            self.schedule = schedule
        }
    }
}

extension GitHub.CodeScanningDefaultSetup.State {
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

extension GitHub.CodeScanningDefaultSetup.Languages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "actions": .actions
            case "c-cpp": .cCpp
            case "csharp": .csharp
            case "go": .go
            case "java-kotlin": .javaKotlin
            case "javascript-typescript": .javascriptTypescript
            case "javascript": .javascript
            case "python": .python
            case "ruby": .ruby
            case "typescript": .typescript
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
        case .javascript: "javascript"
        case .python: "python"
        case .ruby: "ruby"
        case .typescript: "typescript"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningDefaultSetup.RunnerType {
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

extension GitHub.CodeScanningDefaultSetup.QuerySuite {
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

extension GitHub.CodeScanningDefaultSetup.ThreatModel {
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

extension GitHub.CodeScanningDefaultSetup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case notConfigured
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningDefaultSetup {
    public enum Languages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actions
        case cCpp
        case csharp
        case go
        case javaKotlin
        case javascriptTypescript
        case javascript
        case python
        case ruby
        case typescript
        case swift
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningDefaultSetup {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningDefaultSetup {
    public enum QuerySuite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case extended
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningDefaultSetup {
    public enum ThreatModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case remote
        case remoteAndLocal
        case other(Swift.String)
    }
}
