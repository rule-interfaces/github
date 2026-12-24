public import JSON
import Tagged

extension GitHub.API.User.Account {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("__typename", JSON.String()),
            JSON.Member("databaseId", GitHub.API.Reading.Count()),
            JSON.Member("login", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.User.Account.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.User.Account {
        let output = try object.parse(&input)
        guard let kind = GitHub.API.User.Account.Kind(name: output.0, login: output.2) else {
            throw .typeMismatch(expected: "User, Bot or Organization", got: output.0)
        }
        return GitHub.API.User.Account(id: .init(output.1), login: .init(output.2), kind: kind)
    }

    public func serialize(_ output: borrowing GitHub.API.User.Account, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.kind.rawValue, output.id.underlying, output.login.underlying), into: &buffer)
    }
}

extension GitHub.API.User.Account: JSON.Coded {
    public static var coder: Coder { Coder() }
}
