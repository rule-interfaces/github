public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodespaceExportDetails: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var branch: Swift.String?
        public var sha: Swift.String?
        public var id: Swift.String?
        public var exportUrl: Swift.String?
        public var htmlUrl: Swift.String?

        public init(
            state: Swift.String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            branch: Swift.String? = nil,
            sha: Swift.String? = nil,
            id: Swift.String? = nil,
            exportUrl: Swift.String? = nil,
            htmlUrl: Swift.String? = nil
        ) {
            self.state = state
            self.completedAt = completedAt
            self.branch = branch
            self.sha = sha
            self.id = id
            self.exportUrl = exportUrl
            self.htmlUrl = htmlUrl
        }
    }
}
