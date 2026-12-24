public import JSON

extension GitHub.API.Issue.Note {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("body", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Issue.Note.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Issue.Note {
        let output = try object.parse(&input)
        return GitHub.API.Issue.Note(body: output)
    }

    public func serialize(_ output: borrowing GitHub.API.Issue.Note, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            output.body,
            into: &buffer
        )
    }
}

extension GitHub.API.Issue.Note: JSON.Coded {
    public static var coder: Coder { Coder() }
}
