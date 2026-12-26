public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitation: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var role: Swift.String
        public var createdAt: Swift.String
        public var inviter: GitHub.SimpleUser
        public var teamCount: Int64
        public var nodeId: Swift.String
        public var invitationTeamsUrl: Swift.String
        public var login: Swift.String?
        public var email: Swift.String?
        public var failedAt: Swift.String?
        public var failedReason: Swift.String?
        public var invitationSource: Swift.String?

        public init(
            id: Int64,
            role: Swift.String,
            createdAt: Swift.String,
            inviter: GitHub.SimpleUser,
            teamCount: Int64,
            nodeId: Swift.String,
            invitationTeamsUrl: Swift.String,
            login: Swift.String? = nil,
            email: Swift.String? = nil,
            failedAt: Swift.String? = nil,
            failedReason: Swift.String? = nil,
            invitationSource: Swift.String? = nil
        ) {
            self.id = id
            self.role = role
            self.createdAt = createdAt
            self.inviter = inviter
            self.teamCount = teamCount
            self.nodeId = nodeId
            self.invitationTeamsUrl = invitationTeamsUrl
            self.login = login
            self.email = email
            self.failedAt = failedAt
            self.failedReason = failedReason
            self.invitationSource = invitationSource
        }
    }
}
