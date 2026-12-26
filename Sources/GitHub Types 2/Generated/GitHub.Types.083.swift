public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortBlob: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String
        public var sha: Swift.String

        public init(url: Swift.String, sha: Swift.String) {
            self.url = url
            self.sha = sha
        }
    }
}
