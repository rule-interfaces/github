public import IETF_RFC_3339

extension GitHub.Workflow.Run {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Summary: Equatable, Hashable, Sendable {
        public let id: GitHub.Workflow.Run.ID
        public let status: Status?
        public let conclusion: String?
        public let head: String?
        public let workflow: UInt64?
        public let event: String?
        public let name: String?
        public let branch: String?
        public let created: IETF.RFC.`3339`.DateTime?
        public let address: String?

        public init(
            id: GitHub.Workflow.Run.ID,
            status: Status?,
            conclusion: String? = nil,
            head: String? = nil,
            workflow: UInt64? = nil,
            event: String? = nil,
            name: String? = nil,
            branch: String? = nil,
            created: IETF.RFC.`3339`.DateTime? = nil,
            address: String? = nil
        ) {
            self.id = id
            self.status = status
            self.conclusion = conclusion
            self.head = head
            self.workflow = workflow
            self.event = event
            self.name = name
            self.branch = branch
            self.created = created
            self.address = address
        }
    }
}

extension GitHub.Workflow.Run.Summary {
    public var completed: Bool { status == .completed }
}
