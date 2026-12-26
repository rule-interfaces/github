public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PatternConfigurations: PatternConfigurations.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.SecretScanningPatternConfiguration
            func update(
                org: Swift.String,
                _ request: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Reply.Update
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations: HTTP.Interface {}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "secret-scanning/pattern-configurations"
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "secret-scanning/pattern-configurations"
        HTTP.Body.json(GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations {
    public enum Request {}
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var patternConfigVersion: Swift.String?
        public var providerPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings]?
        public var customPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings]?

        public init(
            patternConfigVersion: Swift.String? = nil,
            providerPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings]? = nil,
            customPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings]? = nil
        ) {
            self.patternConfigVersion = patternConfigVersion
            self.providerPatternSettings = providerPatternSettings
            self.customPatternSettings = customPatternSettings
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var patternConfigVersion: Swift.String?

        public init(patternConfigVersion: Swift.String? = nil) {
            self.patternConfigVersion = patternConfigVersion
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings.PushProtectionSetting {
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

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings {
    public enum PushProtectionSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSet
        case disabled
        case enabled
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings.PushProtectionSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings {
    public enum PushProtectionSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderPatternSettings: Hashable, Sendable, JSON.Coded {
        public var tokenType: Swift.String?
        public var pushProtectionSetting: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings.PushProtectionSetting?

        public init(
            tokenType: Swift.String? = nil,
            pushProtectionSetting: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings.PushProtectionSetting? = nil
        ) {
            self.tokenType = tokenType
            self.pushProtectionSetting = pushProtectionSetting
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPatternSettings: Hashable, Sendable, JSON.Coded {
        public var tokenType: Swift.String?
        public var customPatternVersion: Swift.String?
        public var pushProtectionSetting: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings.PushProtectionSetting?

        public init(
            tokenType: Swift.String? = nil,
            customPatternVersion: Swift.String? = nil,
            pushProtectionSetting: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings.PushProtectionSetting? = nil
        ) {
            self.tokenType = tokenType
            self.customPatternVersion = customPatternVersion
            self.pushProtectionSetting = pushProtectionSetting
        }
    }
}
