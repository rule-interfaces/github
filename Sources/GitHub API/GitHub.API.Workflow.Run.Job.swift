public import IETF_RFC_3339
import Product_Macro

extension GitHub.API.Workflow.Run {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Job: Equatable, Hashable, Sendable {
        @Default(nil)
        public let id: UInt64?
        public let name: String
        @Default(nil)
        public let queued: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let started: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let completed: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let conclusion: Conclusion?
        @Default(nil)
        public let runner: String?
    }
}
