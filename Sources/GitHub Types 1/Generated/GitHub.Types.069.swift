public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationExternalPropertyInstallation: Hashable, Sendable, JSON.Coded {
        public var displayName: Swift.String
        public var installation: GitHub.OrganizationExternalPropertyInstallation.Installation

        public init(displayName: Swift.String, installation: GitHub.OrganizationExternalPropertyInstallation.Installation) {
            self.displayName = displayName
            self.installation = installation
        }
    }
}

extension GitHub.OrganizationExternalPropertyInstallation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Installation: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}
