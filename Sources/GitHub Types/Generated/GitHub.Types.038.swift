public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningVariantAnalysis: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var controllerRepo: GitHub.SimpleRepository
        public var actor: GitHub.SimpleUser
        public var queryLanguage: GitHub.CodeScanningVariantAnalysis.QueryLanguage
        public var queryPackUrl: Swift.String
        public var status: GitHub.CodeScanningVariantAnalysis.Status
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var actionsWorkflowRunId: Int64?
        public var failureReason: GitHub.CodeScanningVariantAnalysis.FailureReason?
        public var scannedRepositories: [GitHub.CodeScanningVariantAnalysis.ScannedRepositories]?
        public var skippedRepositories: GitHub.CodeScanningVariantAnalysis.SkippedRepositories?

        public init(
            id: Int64,
            controllerRepo: GitHub.SimpleRepository,
            actor: GitHub.SimpleUser,
            queryLanguage: GitHub.CodeScanningVariantAnalysis.QueryLanguage,
            queryPackUrl: Swift.String,
            status: GitHub.CodeScanningVariantAnalysis.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actionsWorkflowRunId: Int64? = nil,
            failureReason: GitHub.CodeScanningVariantAnalysis.FailureReason? = nil,
            scannedRepositories: [GitHub.CodeScanningVariantAnalysis.ScannedRepositories]? = nil,
            skippedRepositories: GitHub.CodeScanningVariantAnalysis.SkippedRepositories? = nil
        ) {
            self.id = id
            self.controllerRepo = controllerRepo
            self.actor = actor
            self.queryLanguage = queryLanguage
            self.queryPackUrl = queryPackUrl
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.actionsWorkflowRunId = actionsWorkflowRunId
            self.failureReason = failureReason
            self.scannedRepositories = scannedRepositories
            self.skippedRepositories = skippedRepositories
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis.QueryLanguage {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "actions": .actions
            case "cpp": .cpp
            case "csharp": .csharp
            case "go": .go
            case "java": .java
            case "javascript": .javascript
            case "python": .python
            case "ruby": .ruby
            case "rust": .rust
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .actions: "actions"
        case .cpp: "cpp"
        case .csharp: "csharp"
        case .go: "go"
        case .java: "java"
        case .javascript: "javascript"
        case .python: "python"
        case .ruby: "ruby"
        case .rust: "rust"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "succeeded": .succeeded
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .inProgress: "in_progress"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis.FailureReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "no_repos_queried": .noReposQueried
            case "actions_workflow_run_failed": .actionsWorkflowRunFailed
            case "internal_error": .internalError
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .noReposQueried: "no_repos_queried"
        case .actionsWorkflowRunFailed: "actions_workflow_run_failed"
        case .internalError: "internal_error"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis.ScannedRepositories.AnalysisStatus {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "succeeded": .succeeded
            case "failed": .failed
            case "canceled": .canceled
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .canceled: "canceled"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis.ScannedRepositories {
    public enum AnalysisStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case succeeded
        case failed
        case canceled
        case timedOut
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningVariantAnalysis.SkippedRepositories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotFoundRepos: Hashable, Sendable, JSON.Coded {
        public var repositoryCount: Int64
        public var repositoryFullNames: [Swift.String]

        public init(repositoryCount: Int64, repositoryFullNames: [Swift.String]) {
            self.repositoryCount = repositoryCount
            self.repositoryFullNames = repositoryFullNames
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actions
        case cpp
        case csharp
        case go
        case java
        case javascript
        case python
        case ruby
        case rust
        case swift
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningVariantAnalysis {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case succeeded
        case failed
        case cancelled
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningVariantAnalysis {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noReposQueried
        case actionsWorkflowRunFailed
        case internalError
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningVariantAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedRepositories: Hashable, Sendable, JSON.Coded {
        public var repository: GitHub.CodeScanningVariantAnalysisRepository
        public var analysisStatus: GitHub.CodeScanningVariantAnalysis.ScannedRepositories.AnalysisStatus
        public var resultCount: Int64?
        public var artifactSizeInBytes: Int64?
        public var failureMessage: Swift.String?

        public init(
            repository: GitHub.CodeScanningVariantAnalysisRepository,
            analysisStatus: GitHub.CodeScanningVariantAnalysis.ScannedRepositories.AnalysisStatus,
            resultCount: Int64? = nil,
            artifactSizeInBytes: Int64? = nil,
            failureMessage: Swift.String? = nil
        ) {
            self.repository = repository
            self.analysisStatus = analysisStatus
            self.resultCount = resultCount
            self.artifactSizeInBytes = artifactSizeInBytes
            self.failureMessage = failureMessage
        }
    }
}

extension GitHub.CodeScanningVariantAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkippedRepositories: Hashable, Sendable, JSON.Coded {
        public var accessMismatchRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup
        public var notFoundRepos: GitHub.CodeScanningVariantAnalysis.SkippedRepositories.NotFoundRepos
        public var noCodeqlDbRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup
        public var overLimitRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup

        public init(
            accessMismatchRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup,
            notFoundRepos: GitHub.CodeScanningVariantAnalysis.SkippedRepositories.NotFoundRepos,
            noCodeqlDbRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup,
            overLimitRepos: GitHub.CodeScanningVariantAnalysisSkippedRepoGroup
        ) {
            self.accessMismatchRepos = accessMismatchRepos
            self.notFoundRepos = notFoundRepos
            self.noCodeqlDbRepos = noCodeqlDbRepos
            self.overLimitRepos = overLimitRepos
        }
    }
}
