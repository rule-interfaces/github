import Email
public import JSON

extension GitHub.API.User.Email {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("email", JSON.String()),
            JSON.Member("primary", JSON.Bool()),
            JSON.Member("verified", JSON.Bool()),
            JSON.Member("visibility", JSON.Optional(JSON.String()), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.User.Email.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.User.Email {
        let output = try object.parse(&input)
        return GitHub.API.User.Email(
            email: try GitHub.API.Reading.address(output.0),
            primary: output.1,
            verified: output.2,
            visibility: output.3
        )
    }

    public func serialize(_ output: borrowing GitHub.API.User.Email, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.API.Reading.text(output.email), output.primary, output.verified, output.visibility),
            into: &buffer
        )
    }
}

extension GitHub.API.User.Email: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.User.Email: GitHub.API.Listed {}
