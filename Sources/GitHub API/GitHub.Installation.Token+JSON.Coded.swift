import IETF_RFC_3339
public import JSON

extension GitHub.Installation.Token {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("token", JSON.String()),
            JSON.Member("expires_at", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.Installation.Token.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Installation.Token {
        let output = try object.parse(&input)
        guard !output.0.isEmpty else { throw .typeMismatch(expected: "installation token", got: output.0) }
        return GitHub.Installation.Token(value: output.0, expires: try GitHub.Reading.time(output.1))
    }

    public func serialize(_ output: borrowing GitHub.Installation.Token, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.value, GitHub.Reading.text(output.expires)), into: &buffer)
    }
}

extension GitHub.Installation.Token: JSON.Coded {
    public static var coder: Coder { Coder() }
}
