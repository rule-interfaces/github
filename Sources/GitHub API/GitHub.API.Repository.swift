public import Tagged

extension GitHub.API {
    public enum Repository: Sendable {}
}

extension GitHub.API.Repository {
    public typealias ID = Tagged<GitHub.API.Repository, UInt64>

    public typealias Name = Tagged<GitHub.API.Repository, String>
}
