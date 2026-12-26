public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningCustomPatternToCreate: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var pattern: Swift.String
        public var startDelimiter: Swift.String?
        public var endDelimiter: Swift.String?
        public var mustMatch: [Swift.String]?
        public var mustNotMatch: [Swift.String]?

        public init(
            name: Swift.String,
            pattern: Swift.String,
            startDelimiter: Swift.String? = nil,
            endDelimiter: Swift.String? = nil,
            mustMatch: [Swift.String]? = nil,
            mustNotMatch: [Swift.String]? = nil
        ) {
            self.name = name
            self.pattern = pattern
            self.startDelimiter = startDelimiter
            self.endDelimiter = endDelimiter
            self.mustMatch = mustMatch
            self.mustNotMatch = mustNotMatch
        }
    }
}
