public import JSON

extension GitHub.Commit.Authors: GitHub.Queried {
    public static let query = """
        query($commits: [ID!]!) { nodes(ids: $commits) { ... on Commit { oid \
        authors(first: 100) { totalCount nodes { name email user { __typename databaseId login } } } } } }
        """
}

extension GitHub.Commit.Authors {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("query", JSON.String()),
            JSON.Member("variables", JSON.Object(JSON.Member("commits", JSON.Array(JSON.String()))))
        )

        public init() {}
    }
}

extension GitHub.Commit.Authors.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Commit.Authors {
        let output = try object.parse(&input)
        guard output.0 == GitHub.Commit.Authors.query else {
            throw .typeMismatch(expected: "the query of the authors of commits", got: "another query")
        }
        guard let authors = GitHub.Commit.Authors(nodes: output.1) else {
            throw .typeMismatch(expected: "1 to 100 commits", got: "\(output.1.count)")
        }
        return authors
    }

    public func serialize(_ output: borrowing GitHub.Commit.Authors, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((GitHub.Commit.Authors.query, output.nodes), into: &buffer)
    }
}

extension GitHub.Commit.Authors: JSON.Coded {
    public static var coder: Coder { Coder() }
}
