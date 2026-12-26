public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningOptions: Hashable, Sendable, JSON.Coded {
        public var allowAdvanced: Bool?

        public init(allowAdvanced: Bool? = nil) {
            self.allowAdvanced = allowAdvanced
        }
    }
}
