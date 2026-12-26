public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAiScanEnablement: Hashable, Sendable, JSON.Coded {
        public var prScan: GitHub.CodeScanningAiScanEnablement.PrScan
        public var repositoryScan: GitHub.CodeScanningAiScanEnablement.RepositoryScan?
        public var scheduledRepositoryScan: GitHub.CodeScanningAiScanEnablement.ScheduledRepositoryScan?

        public init(
            prScan: GitHub.CodeScanningAiScanEnablement.PrScan,
            repositoryScan: GitHub.CodeScanningAiScanEnablement.RepositoryScan? = nil,
            scheduledRepositoryScan: GitHub.CodeScanningAiScanEnablement.ScheduledRepositoryScan? = nil
        ) {
            self.prScan = prScan
            self.repositoryScan = repositoryScan
            self.scheduledRepositoryScan = scheduledRepositoryScan
        }
    }
}

extension GitHub.CodeScanningAiScanEnablement.PrScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAiScanEnablement.RepositoryScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAiScanEnablement.ScheduledRepositoryScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAiScanEnablement {
    public enum PrScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAiScanEnablement {
    public enum RepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAiScanEnablement {
    public enum ScheduledRepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}
