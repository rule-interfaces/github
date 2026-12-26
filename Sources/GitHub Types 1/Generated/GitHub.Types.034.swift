public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunnerLimits: Hashable, Sendable, JSON.Coded {
        public var publicIps: GitHub.ActionsHostedRunnerLimits.PublicIps

        public init(publicIps: GitHub.ActionsHostedRunnerLimits.PublicIps) {
            self.publicIps = publicIps
        }
    }
}

extension GitHub.ActionsHostedRunnerLimits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicIps: Hashable, Sendable, JSON.Coded {
        public var maximum: Int64
        public var currentUsage: Int64

        public init(maximum: Int64, currentUsage: Int64) {
            self.maximum = maximum
            self.currentUsage = currentUsage
        }
    }
}
