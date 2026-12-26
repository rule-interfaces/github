public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topic: Hashable, Sendable, JSON.Coded {
        public var names: [Swift.String]

        public init(names: [Swift.String]) {
            self.names = names
        }
    }
}

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneTraffic: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var uniques: Int64
        public var clones: [GitHub.Traffic]

        public init(count: Int64, uniques: Int64, clones: [GitHub.Traffic]) {
            self.count = count
            self.uniques = uniques
            self.clones = clones
        }
    }
}
