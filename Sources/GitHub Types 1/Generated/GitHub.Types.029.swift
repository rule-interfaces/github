public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCacheUsageOrgEnterprise: Hashable, Sendable, JSON.Coded {
        public var totalActiveCachesCount: Int64
        public var totalActiveCachesSizeInBytes: Int64

        public init(totalActiveCachesCount: Int64, totalActiveCachesSizeInBytes: Int64) {
            self.totalActiveCachesCount = totalActiveCachesCount
            self.totalActiveCachesSizeInBytes = totalActiveCachesSizeInBytes
        }
    }
}
