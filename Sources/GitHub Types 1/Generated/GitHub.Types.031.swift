public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunnerCustomImageVersion: Hashable, Sendable, JSON.Coded {
        public var version: Swift.String
        public var state: Swift.String
        public var sizeGb: Int64
        public var createdOn: Swift.String
        public var stateDetails: Swift.String

        public init(version: Swift.String, state: Swift.String, sizeGb: Int64, createdOn: Swift.String, stateDetails: Swift.String) {
            self.version = version
            self.state = state
            self.sizeGb = sizeGb
            self.createdOn = createdOn
            self.stateDetails = stateDetails
        }
    }
}
