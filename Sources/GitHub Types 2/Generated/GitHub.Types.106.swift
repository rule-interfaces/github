public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewTraffic: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var uniques: Int64
        public var views: [GitHub.Traffic]

        public init(count: Int64, uniques: Int64, views: [GitHub.Traffic]) {
            self.count = count
            self.uniques = uniques
            self.views = views
        }
    }
}
