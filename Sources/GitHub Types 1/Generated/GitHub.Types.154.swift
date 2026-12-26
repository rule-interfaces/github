public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParticipationStats: Hashable, Sendable, JSON.Coded {
        public var all: [Int64]
        public var owner: [Int64]

        public init(all: [Int64], owner: [Int64]) {
            self.all = all
            self.owner = owner
        }
    }
}
