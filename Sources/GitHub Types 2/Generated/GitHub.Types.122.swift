public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var member: GitHub.SimpleUser

        public init(action: Swift.String, member: GitHub.SimpleUser) {
            self.action = action
            self.member = member
        }
    }
}
