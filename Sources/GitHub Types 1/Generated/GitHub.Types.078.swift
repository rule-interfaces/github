public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCacheRetentionLimitForRepository: Hashable, Sendable, JSON.Coded {
        public var maxCacheRetentionDays: Int64?

        public init(maxCacheRetentionDays: Int64? = nil) {
            self.maxCacheRetentionDays = maxCacheRetentionDays
        }
    }
}

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsCacheStorageLimitForRepository: Hashable, Sendable, JSON.Coded {
        public var maxCacheSizeGb: Int64?

        public init(maxCacheSizeGb: Int64? = nil) {
            self.maxCacheSizeGb = maxCacheSizeGb
        }
    }
}
