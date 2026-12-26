public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotOrganizationSeatBreakdown: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var addedThisCycle: Int64?
        public var pendingCancellation: Int64?
        public var pendingInvitation: Int64?
        public var activeThisCycle: Int64?
        public var inactiveThisCycle: Int64?

        public init(
            total: Int64? = nil,
            addedThisCycle: Int64? = nil,
            pendingCancellation: Int64? = nil,
            pendingInvitation: Int64? = nil,
            activeThisCycle: Int64? = nil,
            inactiveThisCycle: Int64? = nil
        ) {
            self.total = total
            self.addedThisCycle = addedThisCycle
            self.pendingCancellation = pendingCancellation
            self.pendingInvitation = pendingInvitation
            self.activeThisCycle = activeThisCycle
            self.inactiveThisCycle = inactiveThisCycle
        }
    }
}
