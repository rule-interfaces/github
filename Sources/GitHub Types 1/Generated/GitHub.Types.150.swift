public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleaseNotesContent: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var body: Swift.String

        public init(name: Swift.String, body: Swift.String) {
            self.name = name
            self.body = body
        }
    }
}
