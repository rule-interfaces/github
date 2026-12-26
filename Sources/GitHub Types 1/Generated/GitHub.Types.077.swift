public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifact: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var sizeInBytes: Int64
        public var url: Swift.String
        public var archiveDownloadUrl: Swift.String
        public var expired: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var digest: Swift.String?
        public var workflowRun: GitHub.Artifact.WorkflowRun?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            sizeInBytes: Int64,
            url: Swift.String,
            archiveDownloadUrl: Swift.String,
            expired: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            digest: Swift.String? = nil,
            workflowRun: GitHub.Artifact.WorkflowRun? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.sizeInBytes = sizeInBytes
            self.url = url
            self.archiveDownloadUrl = archiveDownloadUrl
            self.expired = expired
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.updatedAt = updatedAt
            self.digest = digest
            self.workflowRun = workflowRun
        }
    }
}

extension GitHub.Artifact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var repositoryId: Int64?
        public var headRepositoryId: Int64?
        public var headBranch: Swift.String?
        public var headSha: Swift.String?

        public init(id: Int64? = nil, repositoryId: Int64? = nil, headRepositoryId: Int64? = nil, headBranch: Swift.String? = nil, headSha: Swift.String? = nil) {
            self.id = id
            self.repositoryId = repositoryId
            self.headRepositoryId = headRepositoryId
            self.headBranch = headBranch
            self.headSha = headSha
        }
    }
}
