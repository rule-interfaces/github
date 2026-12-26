public import JSON

extension GitHub.GraphQL.Project.Addition {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("query", JSON.String(), absent: GitHub.GraphQL.Project.Addition.mutation),
            JSON.Member("variables", JSON.Object(JSON.Member("projectId", JSON.String()), JSON.Member("contentId", JSON.String())))
        )

        public init() {}
    }
}

extension GitHub.GraphQL.Project.Addition.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.GraphQL.Project.Addition {
        let output = try object.parse(&input)
        return GitHub.GraphQL.Project.Addition(project: output.1.0, content: output.1.1)
    }

    public func serialize(_ output: borrowing GitHub.GraphQL.Project.Addition, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.GraphQL.Project.Addition.mutation, (output.project, output.content)),
            into: &buffer
        )
    }
}

extension GitHub.GraphQL.Project.Addition: GitHub.GraphQL.Queried {
    public static var query: String { mutation }
}

extension GitHub.GraphQL.Project.Addition: JSON.Coded {
    public static var coder: Coder { Coder() }
}
