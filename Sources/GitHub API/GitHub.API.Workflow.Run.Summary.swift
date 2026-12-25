public import Git
public import IETF_RFC_3339
import Product_Macro

extension GitHub.API.Workflow.Run {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Summary: Equatable, Hashable, Sendable {
        public let id: GitHub.API.Workflow.Run.ID
        public let status: Status?
        @Default(nil)
        public let conclusion: String?
        @Default(nil)
        public let head: String?
        @Default(nil)
        public let workflow: UInt64?
        @Default(nil)
        public let event: String?
        @Default(nil)
        public let name: String?
        @Default(nil)
        public let branch: Git.Branch?
        @Default(nil)
        public let created: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let address: String?
        @Default(nil)
        public let attempt: UInt64?
    }
}
