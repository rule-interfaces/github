public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueDependenciesSummary: Hashable, Sendable, JSON.Coded {
        public var blockedBy: Int64
        public var blocking: Int64
        public var totalBlockedBy: Int64
        public var totalBlocking: Int64

        public init(blockedBy: Int64, blocking: Int64, totalBlockedBy: Int64, totalBlocking: Int64) {
            self.blockedBy = blockedBy
            self.blocking = blocking
            self.totalBlockedBy = totalBlockedBy
            self.totalBlocking = totalBlocking
        }
    }
}
