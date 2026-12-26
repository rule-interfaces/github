public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningLocationWikiCommit: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Double
        public var endLine: Double
        public var startColumn: Double
        public var endColumn: Double
        public var blobSha: Swift.String
        public var pageUrl: Swift.String
        public var commitSha: Swift.String
        public var commitUrl: Swift.String

        public init(
            path: Swift.String,
            startLine: Double,
            endLine: Double,
            startColumn: Double,
            endColumn: Double,
            blobSha: Swift.String,
            pageUrl: Swift.String,
            commitSha: Swift.String,
            commitUrl: Swift.String
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.blobSha = blobSha
            self.pageUrl = pageUrl
            self.commitSha = commitSha
            self.commitUrl = commitUrl
        }
    }
}
