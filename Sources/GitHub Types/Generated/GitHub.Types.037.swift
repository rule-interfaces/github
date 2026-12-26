public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningVariantAnalysisRepoTask: Hashable, Sendable, JSON.Coded {
        public var repository: GitHub.SimpleRepository
        public var analysisStatus: GitHub.CodeScanningVariantAnalysisRepoTask.AnalysisStatus
        public var artifactSizeInBytes: Int64?
        public var resultCount: Int64?
        public var failureMessage: Swift.String?
        public var databaseCommitSha: Swift.String?
        public var sourceLocationPrefix: Swift.String?
        public var artifactUrl: Swift.String?

        public init(
            repository: GitHub.SimpleRepository,
            analysisStatus: GitHub.CodeScanningVariantAnalysisRepoTask.AnalysisStatus,
            artifactSizeInBytes: Int64? = nil,
            resultCount: Int64? = nil,
            failureMessage: Swift.String? = nil,
            databaseCommitSha: Swift.String? = nil,
            sourceLocationPrefix: Swift.String? = nil,
            artifactUrl: Swift.String? = nil
        ) {
            self.repository = repository
            self.analysisStatus = analysisStatus
            self.artifactSizeInBytes = artifactSizeInBytes
            self.resultCount = resultCount
            self.failureMessage = failureMessage
            self.databaseCommitSha = databaseCommitSha
            self.sourceLocationPrefix = sourceLocationPrefix
            self.artifactUrl = artifactUrl
        }
    }
}

extension GitHub.CodeScanningVariantAnalysisRepoTask.AnalysisStatus {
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

extension GitHub.CodeScanningVariantAnalysisRepoTask {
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
