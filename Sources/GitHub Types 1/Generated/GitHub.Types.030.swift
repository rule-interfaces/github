public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCacheUsageByRepository: Hashable, Sendable, JSON.Coded {
        public var fullName: Swift.String
        public var activeCachesSizeInBytes: Int64
        public var activeCachesCount: Int64

        public init(fullName: Swift.String, activeCachesSizeInBytes: Int64, activeCachesCount: Int64) {
            self.fullName = fullName
            self.activeCachesSizeInBytes = activeCachesSizeInBytes
            self.activeCachesCount = activeCachesCount
        }
    }
}
