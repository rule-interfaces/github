public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runner: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var os: Swift.String
        public var status: Swift.String
        public var busy: Bool
        public var labels: [GitHub.RunnerLabel]
        public var runnerGroupId: Int64?
        public var ephemeral: Bool?
        public var version: Swift.String?

        public init(
            id: Int64,
            name: Swift.String,
            os: Swift.String,
            status: Swift.String,
            busy: Bool,
            labels: [GitHub.RunnerLabel],
            runnerGroupId: Int64? = nil,
            ephemeral: Bool? = nil,
            version: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.os = os
            self.status = status
            self.busy = busy
            self.labels = labels
            self.runnerGroupId = runnerGroupId
            self.ephemeral = ephemeral
            self.version = version
        }
    }
}
