import IETF_RFC_3339
public import JSON

extension GitHub.API.Installation.Token {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("token", JSON.String()),
            JSON.Member("expires_at", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Installation.Token.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Installation.Token {
        let output = try object.parse(&input)
        guard !output.0.isEmpty else { throw .typeMismatch(expected: "installation token", got: output.0) }
        return GitHub.API.Installation.Token(value: output.0, expires: try GitHub.API.Reading.time(output.1))
    }

    public func serialize(_ output: borrowing GitHub.API.Installation.Token, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.value, GitHub.API.Reading.text(output.expires)), into: &buffer)
    }
}

extension GitHub.API.Installation.Token: JSON.Coded {
    public static var coder: Coder { Coder() }
}
