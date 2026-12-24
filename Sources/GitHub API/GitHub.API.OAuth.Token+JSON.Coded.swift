public import JSON

extension GitHub.API.OAuth.Token {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("access_token", JSON.String()),
            JSON.Member("token_type", JSON.String()),
            JSON.Member("scope", GitHub.API.Reading.Text(), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.OAuth.Token.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.OAuth.Token {
        let output = try object.parse(&input)
        guard !output.0.isEmpty else { throw .typeMismatch(expected: "access token", got: output.0) }
        return GitHub.API.OAuth.Token(value: output.0, type: output.1, scope: output.2 ?? "")
    }

    public func serialize(_ output: borrowing GitHub.API.OAuth.Token, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.value, output.type, output.scope),
            into: &buffer
        )
    }
}

extension GitHub.API.OAuth.Token: JSON.Coded {
    public static var coder: Coder { Coder() }
}
