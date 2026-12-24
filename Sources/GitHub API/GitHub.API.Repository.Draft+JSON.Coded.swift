public import JSON

extension GitHub.API.Repository.Draft {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("name", JSON.String()),
            JSON.Member("description", JSON.String()),
            JSON.Member("homepage", JSON.Optional(JSON.String(), nulls: .omitted), absent: .some(nil)),
            JSON.Member("private", JSON.Bool()),
            JSON.Member("has_wiki", JSON.Bool()),
            JSON.Member("auto_init", JSON.Bool())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Draft.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Draft {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Draft(
            name: output.0,
            description: output.1,
            homepage: output.2,
            isPrivate: output.3,
            hasWiki: output.4,
            initialized: output.5
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Draft, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.name, output.description, output.homepage, output.isPrivate, output.hasWiki, output.initialized),
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Draft: JSON.Coded {
    public static var coder: Coder { Coder() }
}
