public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunnerApplication: Hashable, Sendable, JSON.Coded {
        public var os: Swift.String
        public var architecture: Swift.String
        public var downloadUrl: Swift.String
        public var filename: Swift.String
        public var tempDownloadToken: Swift.String?
        public var sha256Checksum: Swift.String?

        public init(os: Swift.String, architecture: Swift.String, downloadUrl: Swift.String, filename: Swift.String, tempDownloadToken: Swift.String? = nil, sha256Checksum: Swift.String? = nil) {
            self.os = os
            self.architecture = architecture
            self.downloadUrl = downloadUrl
            self.filename = filename
            self.tempDownloadToken = tempDownloadToken
            self.sha256Checksum = sha256Checksum
        }
    }
}
