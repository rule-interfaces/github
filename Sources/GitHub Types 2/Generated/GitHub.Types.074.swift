public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryCollaboratorPermission: Hashable, Sendable, JSON.Coded {
        public var permission: Swift.String
        public var roleName: Swift.String
        public var user: GitHub.NullableCollaborator?

        public init(permission: Swift.String, roleName: Swift.String, user: GitHub.NullableCollaborator? = nil) {
            self.permission = permission
            self.roleName = roleName
            self.user = user
        }
    }
}
