public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContributorActivity: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var weeks: [GitHub.ContributorActivity.Weeks]
        public var author: GitHub.NullableSimpleUser?

        public init(total: Int64, weeks: [GitHub.ContributorActivity.Weeks], author: GitHub.NullableSimpleUser? = nil) {
            self.total = total
            self.weeks = weeks
            self.author = author
        }
    }
}

extension GitHub.ContributorActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weeks: Hashable, Sendable, JSON.Coded {
        public var w: Int64?
        public var a: Int64?
        public var d: Int64?
        public var c: Int64?

        public init(w: Int64? = nil, a: Int64? = nil, d: Int64? = nil, c: Int64? = nil) {
            self.w = w
            self.a = a
            self.d = d
            self.c = c
        }
    }
}
