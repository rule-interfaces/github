public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunnerCustomImage: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var platform: Swift.String
        public var totalVersionsSize: Int64
        public var name: Swift.String
        public var source: Swift.String
        public var versionsCount: Int64
        public var latestVersion: Swift.String
        public var state: Swift.String

        public init(id: Int64, platform: Swift.String, totalVersionsSize: Int64, name: Swift.String, source: Swift.String, versionsCount: Int64, latestVersion: Swift.String, state: Swift.String) {
            self.id = id
            self.platform = platform
            self.totalVersionsSize = totalVersionsSize
            self.name = name
            self.source = source
            self.versionsCount = versionsCount
            self.latestVersion = latestVersion
            self.state = state
        }
    }
}
