public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentTraffic: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var title: Swift.String
        public var count: Int64
        public var uniques: Int64

        public init(path: Swift.String, title: Swift.String, count: Int64, uniques: Int64) {
            self.path = path
            self.title = title
            self.count = count
            self.uniques = uniques
        }
    }
}
