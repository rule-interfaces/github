public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodespacesPermissionsCheckForDevcontainer: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool

        public init(accepted: Bool) {
            self.accepted = accepted
        }
    }
}
