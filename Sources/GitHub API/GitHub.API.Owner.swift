public import Tagged

extension GitHub.API {
    public enum Owner: Sendable {}
}

extension GitHub.API.Owner {
    public typealias ID = Tagged<GitHub.API.Owner, UInt64>

    public typealias Login = Tagged<GitHub.API.Owner, String>
}
