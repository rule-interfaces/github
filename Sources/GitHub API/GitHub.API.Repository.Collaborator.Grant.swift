extension GitHub.API.Repository.Collaborator {

    @frozen public struct Grant: Hashable, Sendable {
        public let permission: Permission

        public init(permission: Permission) {
            self.permission = permission
        }
    }
}
