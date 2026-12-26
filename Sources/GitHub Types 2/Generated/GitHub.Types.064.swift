import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUsage: Hashable, Sendable, JSON.Coded {
        public var billable: GitHub.WorkflowUsage.Billable

        public init(billable: GitHub.WorkflowUsage.Billable) {
            self.billable = billable
        }
    }
}

extension GitHub.WorkflowUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UBUNTU: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64?

        public init(totalMs: Int64? = nil) {
            self.totalMs = totalMs
        }
    }
}

extension GitHub.WorkflowUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MACOS: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64?

        public init(totalMs: Int64? = nil) {
            self.totalMs = totalMs
        }
    }
}

extension GitHub.WorkflowUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WINDOWS: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64?

        public init(totalMs: Int64? = nil) {
            self.totalMs = totalMs
        }
    }
}

extension GitHub.WorkflowUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billable: Hashable, Sendable, JSON.Coded {
        @Named("UBUNTU")
        public var ubuntu: GitHub.WorkflowUsage.Billable.UBUNTU?
        @Named("MACOS")
        public var macos: GitHub.WorkflowUsage.Billable.MACOS?
        @Named("WINDOWS")
        public var windows: GitHub.WorkflowUsage.Billable.WINDOWS?

        public init(ubuntu: GitHub.WorkflowUsage.Billable.UBUNTU? = nil, macos: GitHub.WorkflowUsage.Billable.MACOS? = nil, windows: GitHub.WorkflowUsage.Billable.WINDOWS? = nil) {
            self.ubuntu = ubuntu
            self.macos = macos
            self.windows = windows
        }
    }
}
