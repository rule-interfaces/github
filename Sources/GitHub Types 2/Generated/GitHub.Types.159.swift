public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationCommit: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Double
        public var endLine: Double
        public var startColumn: Double
        public var endColumn: Double
        public var blobSha: Swift.String
        public var blobUrl: Swift.String
        public var commitSha: Swift.String
        public var commitUrl: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            path: Swift.String,
            startLine: Double,
            endLine: Double,
            startColumn: Double,
            endColumn: Double,
            blobSha: Swift.String,
            blobUrl: Swift.String,
            commitSha: Swift.String,
            commitUrl: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.blobSha = blobSha
            self.blobUrl = blobUrl
            self.commitSha = commitSha
            self.commitUrl = commitUrl
            self.htmlUrl = htmlUrl
        }
    }
}
