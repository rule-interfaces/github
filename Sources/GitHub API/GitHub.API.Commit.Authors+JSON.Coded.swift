public import JSON

extension GitHub.API.Commit.Authors: GitHub.API.Queried {
    public static let query = """
        query($commits: [ID!]!) { nodes(ids: $commits) { ... on Commit { oid \
        authors(first: 100) { totalCount nodes { name email user { __typename databaseId login } } } } } }
        """
}

extension GitHub.API.Commit.Authors {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("query", JSON.String()),
            JSON.Member("variables", JSON.Object(JSON.Member("commits", JSON.Array(JSON.String()))))
        )

        public init() {}
    }
}

extension GitHub.API.Commit.Authors.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Commit.Authors {
        let output = try object.parse(&input)
        guard output.0 == GitHub.API.Commit.Authors.query else {
            throw .typeMismatch(expected: "the query of the authors of commits", got: "another query")
        }
        guard let authors = GitHub.API.Commit.Authors(nodes: output.1) else {
            throw .typeMismatch(expected: "1 to 100 commits", got: "\(output.1.count)")
        }
        return authors
    }

    public func serialize(_ output: borrowing GitHub.API.Commit.Authors, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((GitHub.API.Commit.Authors.query, output.nodes), into: &buffer)
    }
}

extension GitHub.API.Commit.Authors: JSON.Coded {
    public static var coder: Coder { Coder() }
}
