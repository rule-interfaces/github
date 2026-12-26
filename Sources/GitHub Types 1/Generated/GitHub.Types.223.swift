public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeQualityFindingRule: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var title: Swift.String
        public var description: Swift.String
        public var severity: GitHub.CodeQualityFindingRule.Severity
        public var category: GitHub.CodeQualityFindingRule.Category
        public var help: Swift.String?

        public init(
            id: Swift.String,
            title: Swift.String,
            description: Swift.String,
            severity: GitHub.CodeQualityFindingRule.Severity,
            category: GitHub.CodeQualityFindingRule.Category,
            help: Swift.String? = nil
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.severity = severity
            self.category = category
            self.help = help
        }
    }
}

extension GitHub.CodeQualityFindingRule.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            case "note": .note
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .note: "note"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeQualityFindingRule.Category {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "maintainability": .maintainability
            case "reliability": .reliability
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .maintainability: "maintainability"
        case .reliability: "reliability"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeQualityFindingRule {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case note
        case none
        case other(Swift.String)
    }
}

extension GitHub.CodeQualityFindingRule {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case maintainability
        case reliability
        case other(Swift.String)
    }
}
