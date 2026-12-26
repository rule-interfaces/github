public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningDefaultSetupUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var runId: Int64?
        public var runUrl: Swift.String?

        public init(runId: Int64? = nil, runUrl: Swift.String? = nil) {
            self.runId = runId
            self.runUrl = runUrl
        }
    }
}
