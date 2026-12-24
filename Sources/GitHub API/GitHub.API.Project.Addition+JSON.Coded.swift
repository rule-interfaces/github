public import JSON

extension GitHub.API.Project.Addition {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("query", JSON.String(), absent: GitHub.API.Project.Addition.mutation),
            JSON.Member("variables", JSON.Object(JSON.Member("projectId", JSON.String()), JSON.Member("contentId", JSON.String())))
        )

        public init() {}
    }
}

extension GitHub.API.Project.Addition.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Project.Addition {
        let output = try object.parse(&input)
        return GitHub.API.Project.Addition(project: output.1.0, content: output.1.1)
    }

    public func serialize(_ output: borrowing GitHub.API.Project.Addition, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.API.Project.Addition.mutation, (output.project, output.content)),
            into: &buffer
        )
    }
}

extension GitHub.API.Project.Addition: JSON.Coded {
    public static var coder: Coder { Coder() }
}
