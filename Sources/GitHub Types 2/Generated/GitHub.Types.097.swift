public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningPushProtectionBypass: Hashable, Sendable, JSON.Coded {
        public var reason: GitHub.SecretScanningPushProtectionBypass.Reason?
        public var expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tokenType: Swift.String?

        public init(reason: GitHub.SecretScanningPushProtectionBypass.Reason? = nil, expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, tokenType: Swift.String? = nil) {
            self.reason = reason
            self.expireAt = expireAt
            self.tokenType = tokenType
        }
    }
}

extension GitHub.SecretScanningPushProtectionBypass.Reason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "used_in_tests": .usedInTests
            case "will_fix_later": .willFixLater
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false_positive"
        case .usedInTests: "used_in_tests"
        case .willFixLater: "will_fix_later"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningPushProtectionBypass {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case usedInTests
        case willFixLater
        case other(Swift.String)
    }
}
