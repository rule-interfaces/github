import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRunUsage: Hashable, Sendable, JSON.Coded {
        public var billable: GitHub.WorkflowRunUsage.Billable
        public var runDurationMs: Int64?

        public init(billable: GitHub.WorkflowRunUsage.Billable, runDurationMs: Int64? = nil) {
            self.billable = billable
            self.runDurationMs = runDurationMs
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable.UBUNTU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobRuns: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var durationMs: Int64

        public init(jobId: Int64, durationMs: Int64) {
            self.jobId = jobId
            self.durationMs = durationMs
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable.MACOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobRuns: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var durationMs: Int64

        public init(jobId: Int64, durationMs: Int64) {
            self.jobId = jobId
            self.durationMs = durationMs
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable.WINDOWS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobRuns: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var durationMs: Int64

        public init(jobId: Int64, durationMs: Int64) {
            self.jobId = jobId
            self.durationMs = durationMs
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UBUNTU: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64
        public var jobs: Int64
        public var jobRuns: [GitHub.WorkflowRunUsage.Billable.UBUNTU.JobRuns]?

        public init(totalMs: Int64, jobs: Int64, jobRuns: [GitHub.WorkflowRunUsage.Billable.UBUNTU.JobRuns]? = nil) {
            self.totalMs = totalMs
            self.jobs = jobs
            self.jobRuns = jobRuns
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MACOS: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64
        public var jobs: Int64
        public var jobRuns: [GitHub.WorkflowRunUsage.Billable.MACOS.JobRuns]?

        public init(totalMs: Int64, jobs: Int64, jobRuns: [GitHub.WorkflowRunUsage.Billable.MACOS.JobRuns]? = nil) {
            self.totalMs = totalMs
            self.jobs = jobs
            self.jobRuns = jobRuns
        }
    }
}

extension GitHub.WorkflowRunUsage.Billable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WINDOWS: Hashable, Sendable, JSON.Coded {
        public var totalMs: Int64
        public var jobs: Int64
        public var jobRuns: [GitHub.WorkflowRunUsage.Billable.WINDOWS.JobRuns]?

        public init(totalMs: Int64, jobs: Int64, jobRuns: [GitHub.WorkflowRunUsage.Billable.WINDOWS.JobRuns]? = nil) {
            self.totalMs = totalMs
            self.jobs = jobs
            self.jobRuns = jobRuns
        }
    }
}

extension GitHub.WorkflowRunUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billable: Hashable, Sendable, JSON.Coded {
        @Named("UBUNTU")
        public var ubuntu: GitHub.WorkflowRunUsage.Billable.UBUNTU?
        @Named("MACOS")
        public var macos: GitHub.WorkflowRunUsage.Billable.MACOS?
        @Named("WINDOWS")
        public var windows: GitHub.WorkflowRunUsage.Billable.WINDOWS?

        public init(ubuntu: GitHub.WorkflowRunUsage.Billable.UBUNTU? = nil, macos: GitHub.WorkflowRunUsage.Billable.MACOS? = nil, windows: GitHub.WorkflowRunUsage.Billable.WINDOWS? = nil) {
            self.ubuntu = ubuntu
            self.macos = macos
            self.windows = windows
        }
    }
}
