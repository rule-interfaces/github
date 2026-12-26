public import JSON
import Tagged

extension GitHub.GraphQL.Owner.Repositories: GitHub.GraphQL.Queried {
    public static let query = """
        query($owner: String!, $after: String, $first: Int!, $privacy: RepositoryPrivacy) { repositoryOwner(login: $owner) { __typename \
        ... on Organization { repositories(first: $first, after: $after, privacy: $privacy) { ...page } } \
        ... on User { repositories(first: $first, after: $after, privacy: $privacy, ownerAffiliations: OWNER) { ...page } } } } \
        fragment page on RepositoryConnection { totalCount pageInfo { hasNextPage endCursor } nodes { databaseId name visibility isArchived isEmpty description } }
        """
}

extension GitHub.GraphQL.Owner.Repositories {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("query", JSON.String()),
            JSON.Member(
                "variables",
                JSON.Object(
                    JSON.Member("owner", JSON.String()),
                    JSON.Member("after", JSON.Optional(JSON.String()), absent: .some(nil)),
                    JSON.Member("first", JSON.Number<Int>()),
                    JSON.Member("privacy", JSON.Optional(JSON.String()), absent: .some(nil))
                )
            )
        )

        public init() {}
    }
}

extension GitHub.GraphQL.Owner.Repositories.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.GraphQL.Owner.Repositories {
        let output = try object.parse(&input)
        guard output.0 == GitHub.GraphQL.Owner.Repositories.query else {
            throw .typeMismatch(expected: "the query of an owner's repositories", got: "another query")
        }
        let variables = output.1
        guard variables.2 > 0, let size = GitHub.API.Page.Size(rawValue: UInt(variables.2)) else {
            throw .typeMismatch(expected: "page size", got: "\(variables.2)")
        }
        if let privacy = variables.3, privacy != "PUBLIC" { throw .typeMismatch(expected: "PUBLIC or null", got: privacy) }
        return GitHub.GraphQL.Owner.Repositories(owner: .init(variables.0), public: variables.3 != nil, after: variables.1, size: size)
    }

    public func serialize(_ output: borrowing GitHub.GraphQL.Owner.Repositories, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                GitHub.GraphQL.Owner.Repositories.query,
                (output.owner.underlying, output.after, Int(output.size.count), output.public ? "PUBLIC" : nil)
            ),
            into: &buffer
        )
    }
}

extension GitHub.GraphQL.Owner.Repositories: JSON.Coded {
    public static var coder: Coder { Coder() }
}
