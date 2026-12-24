public import Tagged

extension GitHub.API {
    public enum Organization: Sendable {}
}

extension GitHub.API.Organization {
    public typealias Name = Tagged<GitHub.API.Organization, String>
}
