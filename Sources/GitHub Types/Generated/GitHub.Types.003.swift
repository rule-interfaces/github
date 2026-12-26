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
    public struct DependabotAlertWithRepository: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var state: GitHub.DependabotAlertWithRepository.State
        public var dependency: GitHub.DependabotAlertWithRepository.Dependency
        public var securityAdvisory: GitHub.DependabotAlertSecurityAdvisory
        public var securityVulnerability: GitHub.DependabotAlertSecurityVulnerability
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var repository: GitHub.SimpleRepository
        public var dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dismissedBy: GitHub.NullableSimpleUser?
        public var dismissedReason: GitHub.DependabotAlertWithRepository.DismissedReason?
        public var dismissedComment: Swift.String?
        public var fixedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var autoDismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dismissalRequest: GitHub.DependabotAlertDismissalRequestSimple?
        public var assignees: [GitHub.SimpleUser]?
        public var reachability: GitHub.DependabotAlertWithRepository.Reachability?

        public init(
            number: Int64,
            state: GitHub.DependabotAlertWithRepository.State,
            dependency: GitHub.DependabotAlertWithRepository.Dependency,
            securityAdvisory: GitHub.DependabotAlertSecurityAdvisory,
            securityVulnerability: GitHub.DependabotAlertSecurityVulnerability,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            repository: GitHub.SimpleRepository,
            dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dismissedBy: GitHub.NullableSimpleUser? = nil,
            dismissedReason: GitHub.DependabotAlertWithRepository.DismissedReason? = nil,
            dismissedComment: Swift.String? = nil,
            fixedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            autoDismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dismissalRequest: GitHub.DependabotAlertDismissalRequestSimple? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            reachability: GitHub.DependabotAlertWithRepository.Reachability? = nil
        ) {
            self.number = number
            self.state = state
            self.dependency = dependency
            self.securityAdvisory = securityAdvisory
            self.securityVulnerability = securityVulnerability
            self.url = url
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.repository = repository
            self.dismissedAt = dismissedAt
            self.dismissedBy = dismissedBy
            self.dismissedReason = dismissedReason
            self.dismissedComment = dismissedComment
            self.fixedAt = fixedAt
            self.autoDismissedAt = autoDismissedAt
            self.dismissalRequest = dismissalRequest
            self.assignees = assignees
            self.reachability = reachability
        }
    }
}

extension GitHub.DependabotAlertWithRepository.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "auto_dismissed": .autoDismissed
            case "dismissed": .dismissed
            case "fixed": .fixed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .autoDismissed: "auto_dismissed"
        case .dismissed: "dismissed"
        case .fixed: "fixed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Dependency.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "development": .development
            case "runtime": .runtime
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .development: "development"
        case .runtime: "runtime"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Dependency.Relationship {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "direct": .direct
            case "transitive": .transitive
            case "inconclusive": .inconclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .unknown: "unknown"
        case .direct: "direct"
        case .transitive: "transitive"
        case .inconclusive: "inconclusive"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Dependency {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case runtime
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository.Dependency {
    public enum Relationship: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case direct
        case transitive
        case inconclusive
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository.DismissedReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "fix_started": .fixStarted
            case "inaccurate": .inaccurate
            case "no_bandwidth": .noBandwidth
            case "not_used": .notUsed
            case "tolerable_risk": .tolerableRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .fixStarted: "fix_started"
        case .inaccurate: "inaccurate"
        case .noBandwidth: "no_bandwidth"
        case .notUsed: "not_used"
        case .tolerableRisk: "tolerable_risk"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Reachability.Verdict {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reachable": .reachable
            case "unreachable": .unreachable
            case "potentially_reachable": .potentiallyReachable
            case "unavailable": .unavailable
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reachable: "reachable"
        case .unreachable: "unreachable"
        case .potentiallyReachable: "potentially_reachable"
        case .unavailable: "unavailable"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Reachability.Reason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "unavailable_unsupported_ecosystem": .unavailableUnsupportedEcosystem
            case "unavailable_analysis_timed_out": .unavailableAnalysisTimedOut
            case "potentially_reachable_invalid_manifest_path": .potentiallyReachableInvalidManifestPath
            case "potentially_reachable_missing_vulnerable_function_annotation": .potentiallyReachableMissingVulnerableFunctionAnnotation
            case "potentially_reachable_dependency_not_found": .potentiallyReachableDependencyNotFound
            case "potentially_reachable_dependency_analysis_incomplete": .potentiallyReachableDependencyAnalysisIncomplete
            case "potentially_reachable_repository_analysis_incomplete": .potentiallyReachableRepositoryAnalysisIncomplete
            case "potentially_reachable_call_found_outside_manifest_scope": .potentiallyReachableCallFoundOutsideManifestScope
            case "potentially_reachable_unclassified_analysis_state": .potentiallyReachableUnclassifiedAnalysisState
            case "reachable_vulnerable_function_called": .reachableVulnerableFunctionCalled
            case "unreachable_vulnerable_function_not_called": .unreachableVulnerableFunctionNotCalled
            case "potentially_reachable_unresolved_dynamic_call": .potentiallyReachableUnresolvedDynamicCall
            case "potentially_reachable_vulnerability_not_reviewable": .potentiallyReachableVulnerabilityNotReviewable
            case "potentially_reachable_minified_files_function": .potentiallyReachableMinifiedFilesFunction
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .unknown: "unknown"
        case .unavailableUnsupportedEcosystem: "unavailable_unsupported_ecosystem"
        case .unavailableAnalysisTimedOut: "unavailable_analysis_timed_out"
        case .potentiallyReachableInvalidManifestPath: "potentially_reachable_invalid_manifest_path"
        case .potentiallyReachableMissingVulnerableFunctionAnnotation: "potentially_reachable_missing_vulnerable_function_annotation"
        case .potentiallyReachableDependencyNotFound: "potentially_reachable_dependency_not_found"
        case .potentiallyReachableDependencyAnalysisIncomplete: "potentially_reachable_dependency_analysis_incomplete"
        case .potentiallyReachableRepositoryAnalysisIncomplete: "potentially_reachable_repository_analysis_incomplete"
        case .potentiallyReachableCallFoundOutsideManifestScope: "potentially_reachable_call_found_outside_manifest_scope"
        case .potentiallyReachableUnclassifiedAnalysisState: "potentially_reachable_unclassified_analysis_state"
        case .reachableVulnerableFunctionCalled: "reachable_vulnerable_function_called"
        case .unreachableVulnerableFunctionNotCalled: "unreachable_vulnerable_function_not_called"
        case .potentiallyReachableUnresolvedDynamicCall: "potentially_reachable_unresolved_dynamic_call"
        case .potentiallyReachableVulnerabilityNotReviewable: "potentially_reachable_vulnerability_not_reviewable"
        case .potentiallyReachableMinifiedFilesFunction: "potentially_reachable_minified_files_function"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertWithRepository.Reachability {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reachable
        case unreachable
        case potentiallyReachable
        case unavailable
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository.Reachability {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case unavailableUnsupportedEcosystem
        case unavailableAnalysisTimedOut
        case potentiallyReachableInvalidManifestPath
        case potentiallyReachableMissingVulnerableFunctionAnnotation
        case potentiallyReachableDependencyNotFound
        case potentiallyReachableDependencyAnalysisIncomplete
        case potentiallyReachableRepositoryAnalysisIncomplete
        case potentiallyReachableCallFoundOutsideManifestScope
        case potentiallyReachableUnclassifiedAnalysisState
        case reachableVulnerableFunctionCalled
        case unreachableVulnerableFunctionNotCalled
        case potentiallyReachableUnresolvedDynamicCall
        case potentiallyReachableVulnerabilityNotReviewable
        case potentiallyReachableMinifiedFilesFunction
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoDismissed
        case dismissed
        case fixed
        case open
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dependency: Hashable, Sendable, JSON.Coded {
        public var package: GitHub.DependabotAlertPackage?
        public var manifestPath: Swift.String?
        public var versionRequirement: Swift.String?
        public var scope: GitHub.DependabotAlertWithRepository.Dependency.Scope?
        public var relationship: GitHub.DependabotAlertWithRepository.Dependency.Relationship?

        public init(
            package: GitHub.DependabotAlertPackage? = nil,
            manifestPath: Swift.String? = nil,
            versionRequirement: Swift.String? = nil,
            scope: GitHub.DependabotAlertWithRepository.Dependency.Scope? = nil,
            relationship: GitHub.DependabotAlertWithRepository.Dependency.Relationship? = nil
        ) {
            self.package = package
            self.manifestPath = manifestPath
            self.versionRequirement = versionRequirement
            self.scope = scope
            self.relationship = relationship
        }
    }
}

extension GitHub.DependabotAlertWithRepository {
    public enum DismissedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixStarted
        case inaccurate
        case noBandwidth
        case notUsed
        case tolerableRisk
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertWithRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reachability: Hashable, Sendable, JSON.Coded {
        public var verdict: GitHub.DependabotAlertWithRepository.Reachability.Verdict
        public var reason: GitHub.DependabotAlertWithRepository.Reachability.Reason?

        public init(verdict: GitHub.DependabotAlertWithRepository.Reachability.Verdict, reason: GitHub.DependabotAlertWithRepository.Reachability.Reason? = nil) {
            self.verdict = verdict
            self.reason = reason
        }
    }
}
