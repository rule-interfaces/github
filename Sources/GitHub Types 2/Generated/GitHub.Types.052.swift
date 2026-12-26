public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningCustomPatternToDelete: Hashable, Sendable, JSON.Coded {
        public var patternId: Int64
        public var customPatternVersion: Swift.String?

        public init(patternId: Int64, customPatternVersion: Swift.String? = nil) {
            self.patternId = patternId
            self.customPatternVersion = customPatternVersion
        }
    }
}
