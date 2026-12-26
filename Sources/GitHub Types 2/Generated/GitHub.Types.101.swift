public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StargazerHistory: Hashable, Sendable, JSON.Coded {
        public var days: [Int64]
        public var total: Int64
        public var week: Int64

        public init(days: [Int64], total: Int64, week: Int64) {
            self.days = days
            self.total = total
            self.week = week
        }
    }
}
