public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationActionsLog: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Double
        public var endLine: Double
        public var startColumn: Double
        public var endColumn: Double
        public var commitSha: Swift.String?
        public var workflowRunId: Int64?
        public var jobId: Int64?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            path: Swift.String,
            startLine: Double,
            endLine: Double,
            startColumn: Double,
            endColumn: Double,
            commitSha: Swift.String? = nil,
            workflowRunId: Int64? = nil,
            jobId: Int64? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.commitSha = commitSha
            self.workflowRunId = workflowRunId
            self.jobId = jobId
            self.htmlUrl = htmlUrl
        }
    }
}
