public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlertWithMetadata: Hashable, Sendable, JSON.Coded {
        public var number: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var state: GitHub.SecretScanningAlertWithMetadata.State?
        public var resolution: GitHub.SecretScanningAlertWithMetadata.Resolution?
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolvedBy: GitHub.NullableSimpleUser?
        public var resolutionComment: Swift.String?
        public var secretType: Swift.String?
        public var secretTypeDisplayName: Swift.String?
        public var provider: Swift.String?
        public var providerSlug: Swift.String?
        public var secret: Swift.String?
        public var pushProtectionBypassed: Bool?
        public var pushProtectionBypassedBy: GitHub.NullableSimpleUser?
        public var pushProtectionBypassedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pushProtectionBypassRequestReviewer: GitHub.NullableSimpleUser?
        public var pushProtectionBypassRequestReviewerComment: Swift.String?
        public var pushProtectionBypassRequestComment: Swift.String?
        public var pushProtectionBypassRequestHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var validity: GitHub.SecretScanningAlertWithMetadata.Validity?
        public var publiclyLeaked: Bool?
        public var multiRepo: Bool?
        public var isBase64Encoded: Bool?
        public var firstLocationDetected: GitHub.NullableSecretScanningFirstDetectedLocation?
        public var hasMoreLocations: Bool?
        public var assignedTo: GitHub.NullableSimpleUser?
        public var closureRequestComment: Swift.String?
        public var closureRequestReviewerComment: Swift.String?
        public var closureRequestReviewer: GitHub.NullableSimpleUser?
        public var metadata: [GitHub.SecretScanningAlertWithMetadata.Metadata]?

        public init(
            number: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            state: GitHub.SecretScanningAlertWithMetadata.State? = nil,
            resolution: GitHub.SecretScanningAlertWithMetadata.Resolution? = nil,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolvedBy: GitHub.NullableSimpleUser? = nil,
            resolutionComment: Swift.String? = nil,
            secretType: Swift.String? = nil,
            secretTypeDisplayName: Swift.String? = nil,
            provider: Swift.String? = nil,
            providerSlug: Swift.String? = nil,
            secret: Swift.String? = nil,
            pushProtectionBypassed: Bool? = nil,
            pushProtectionBypassedBy: GitHub.NullableSimpleUser? = nil,
            pushProtectionBypassedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pushProtectionBypassRequestReviewer: GitHub.NullableSimpleUser? = nil,
            pushProtectionBypassRequestReviewerComment: Swift.String? = nil,
            pushProtectionBypassRequestComment: Swift.String? = nil,
            pushProtectionBypassRequestHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            validity: GitHub.SecretScanningAlertWithMetadata.Validity? = nil,
            publiclyLeaked: Bool? = nil,
            multiRepo: Bool? = nil,
            isBase64Encoded: Bool? = nil,
            firstLocationDetected: GitHub.NullableSecretScanningFirstDetectedLocation? = nil,
            hasMoreLocations: Bool? = nil,
            assignedTo: GitHub.NullableSimpleUser? = nil,
            closureRequestComment: Swift.String? = nil,
            closureRequestReviewerComment: Swift.String? = nil,
            closureRequestReviewer: GitHub.NullableSimpleUser? = nil,
            metadata: [GitHub.SecretScanningAlertWithMetadata.Metadata]? = nil
        ) {
            self.number = number
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.locationsUrl = locationsUrl
            self.state = state
            self.resolution = resolution
            self.resolvedAt = resolvedAt
            self.resolvedBy = resolvedBy
            self.resolutionComment = resolutionComment
            self.secretType = secretType
            self.secretTypeDisplayName = secretTypeDisplayName
            self.provider = provider
            self.providerSlug = providerSlug
            self.secret = secret
            self.pushProtectionBypassed = pushProtectionBypassed
            self.pushProtectionBypassedBy = pushProtectionBypassedBy
            self.pushProtectionBypassedAt = pushProtectionBypassedAt
            self.pushProtectionBypassRequestReviewer = pushProtectionBypassRequestReviewer
            self.pushProtectionBypassRequestReviewerComment = pushProtectionBypassRequestReviewerComment
            self.pushProtectionBypassRequestComment = pushProtectionBypassRequestComment
            self.pushProtectionBypassRequestHtmlUrl = pushProtectionBypassRequestHtmlUrl
            self.validity = validity
            self.publiclyLeaked = publiclyLeaked
            self.multiRepo = multiRepo
            self.isBase64Encoded = isBase64Encoded
            self.firstLocationDetected = firstLocationDetected
            self.hasMoreLocations = hasMoreLocations
            self.assignedTo = assignedTo
            self.closureRequestComment = closureRequestComment
            self.closureRequestReviewerComment = closureRequestReviewerComment
            self.closureRequestReviewer = closureRequestReviewer
            self.metadata = metadata
        }
    }
}

extension GitHub.SecretScanningAlertWithMetadata.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningAlertWithMetadata.Resolution {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "wont_fix": .wontFix
            case "revoked": .revoked
            case "used_in_tests": .usedInTests
            case "pattern_edited": .patternEdited
            case "pattern_deleted": .patternDeleted
            case "hidden_by_config": .hiddenByConfig
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false_positive"
        case .wontFix: "wont_fix"
        case .revoked: "revoked"
        case .usedInTests: "used_in_tests"
        case .patternEdited: "pattern_edited"
        case .patternDeleted: "pattern_deleted"
        case .hiddenByConfig: "hidden_by_config"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningAlertWithMetadata.Validity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningAlertWithMetadata {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case resolved
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningAlertWithMetadata {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case wontFix
        case revoked
        case usedInTests
        case patternEdited
        case patternDeleted
        case hiddenByConfig
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningAlertWithMetadata {
    public enum Validity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case unknown
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningAlertWithMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var value: Swift.String

        public init(key: Swift.String, value: Swift.String) {
            self.key = key
            self.value = value
        }
    }
}
