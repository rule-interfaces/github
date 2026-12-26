public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAiScanOrgSettings: Hashable, Sendable, JSON.Coded {
        public var prScan: GitHub.CodeScanningAiScanOrgSettings.PrScan
        public var repositoryScan: GitHub.CodeScanningAiScanOrgSettings.RepositoryScan?

        public init(prScan: GitHub.CodeScanningAiScanOrgSettings.PrScan, repositoryScan: GitHub.CodeScanningAiScanOrgSettings.RepositoryScan? = nil) {
            self.prScan = prScan
            self.repositoryScan = repositoryScan
        }
    }
}

extension GitHub.CodeScanningAiScanOrgSettings.PrScan {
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

extension GitHub.CodeScanningAiScanOrgSettings.RepositoryScan {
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

extension GitHub.CodeScanningAiScanOrgSettings {
    public enum PrScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAiScanOrgSettings {
    public enum RepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}
