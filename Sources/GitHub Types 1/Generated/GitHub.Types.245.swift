public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesSourceHash: Hashable, Sendable, JSON.Coded {
        public var branch: Swift.String
        public var path: Swift.String

        public init(branch: Swift.String, path: Swift.String) {
            self.branch = branch
            self.path = path
        }
    }
}
