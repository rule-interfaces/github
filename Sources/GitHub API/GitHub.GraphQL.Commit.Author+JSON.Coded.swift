public import JSON
import Tagged

extension GitHub.GraphQL.Commit.Author {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("name", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("email", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("user", JSON.Optional(GitHub.GraphQL.Account.coder), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.GraphQL.Commit.Author.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.GraphQL.Commit.Author {
        let output = try object.parse(&input)
        return GitHub.GraphQL.Commit.Author(name: output.0, email: output.1.map { .init($0) }, account: output.2)
    }

    public func serialize(_ output: borrowing GitHub.GraphQL.Commit.Author, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.name, output.email?.underlying, output.account), into: &buffer)
    }
}

extension GitHub.GraphQL.Commit.Author: JSON.Coded {
    public static var coder: Coder { Coder() }
}
