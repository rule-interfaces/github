public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningPatternConfiguration: Hashable, Sendable, JSON.Coded {
        public var patternConfigVersion: Swift.String?
        public var providerPatternOverrides: [GitHub.SecretScanningPatternOverride]?
        public var customPatternOverrides: [GitHub.SecretScanningPatternOverride]?

        public init(
            patternConfigVersion: Swift.String? = nil,
            providerPatternOverrides: [GitHub.SecretScanningPatternOverride]? = nil,
            customPatternOverrides: [GitHub.SecretScanningPatternOverride]? = nil
        ) {
            self.patternConfigVersion = patternConfigVersion
            self.providerPatternOverrides = providerPatternOverrides
            self.customPatternOverrides = customPatternOverrides
        }
    }
}
