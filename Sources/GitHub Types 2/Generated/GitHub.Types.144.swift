public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningPatternOverride: Hashable, Sendable, JSON.Coded {
        public var tokenType: Swift.String?
        public var customPatternVersion: Swift.String?
        public var slug: Swift.String?
        public var displayName: Swift.String?
        public var alertTotal: Int64?
        public var alertTotalPercentage: Int64?
        public var falsePositives: Int64?
        public var falsePositiveRate: Int64?
        public var bypassRate: Int64?
        public var defaultSetting: GitHub.SecretScanningPatternOverride.DefaultSetting?
        public var enterpriseSetting: GitHub.SecretScanningPatternOverride.EnterpriseSetting?
        public var setting: GitHub.SecretScanningPatternOverride.Setting?

        public init(
            tokenType: Swift.String? = nil,
            customPatternVersion: Swift.String? = nil,
            slug: Swift.String? = nil,
            displayName: Swift.String? = nil,
            alertTotal: Int64? = nil,
            alertTotalPercentage: Int64? = nil,
            falsePositives: Int64? = nil,
            falsePositiveRate: Int64? = nil,
            bypassRate: Int64? = nil,
            defaultSetting: GitHub.SecretScanningPatternOverride.DefaultSetting? = nil,
            enterpriseSetting: GitHub.SecretScanningPatternOverride.EnterpriseSetting? = nil,
            setting: GitHub.SecretScanningPatternOverride.Setting? = nil
        ) {
            self.tokenType = tokenType
            self.customPatternVersion = customPatternVersion
            self.slug = slug
            self.displayName = displayName
            self.alertTotal = alertTotal
            self.alertTotalPercentage = alertTotalPercentage
            self.falsePositives = falsePositives
            self.falsePositiveRate = falsePositiveRate
            self.bypassRate = bypassRate
            self.defaultSetting = defaultSetting
            self.enterpriseSetting = enterpriseSetting
            self.setting = setting
        }
    }
}

extension GitHub.SecretScanningPatternOverride.DefaultSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "not-set": .notSet
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notSet: "not-set"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningPatternOverride.EnterpriseSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "not-set": .notSet
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notSet: "not-set"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningPatternOverride.Setting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "not-set": .notSet
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notSet: "not-set"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningPatternOverride {
    public enum DefaultSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSet
        case disabled
        case enabled
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningPatternOverride {
    public enum EnterpriseSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSet
        case disabled
        case enabled
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningPatternOverride {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSet
        case disabled
        case enabled
        case other(Swift.String)
    }
}
