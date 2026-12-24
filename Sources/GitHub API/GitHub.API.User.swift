public import Tagged

extension GitHub.API {
    public enum User: Sendable {}
}

extension GitHub.API.User {
    public typealias ID = Tagged<GitHub.API.User, UInt64>

    public typealias Login = Tagged<GitHub.API.User, String>
}
