public import JSON

extension GitHub.API.Issue.Listing.Entry {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("number", JSON.Number<Int>()),
            JSON.Member("title", JSON.String()),
            JSON.Member("body", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("state", JSON.String()),
            JSON.Member("pull_request", JSON.Optional(JSON.Object(JSON.Member("url", GitHub.API.Reading.Text(), absent: .some(nil)))), absent: .some(nil)),
            JSON.Member("labels", JSON.Optional(JSON.Array(JSON.Object(JSON.Member("name", JSON.String())))), absent: .some(nil)),
            JSON.Member("user", JSON.Optional(JSON.Object(JSON.Member("login", JSON.String()))), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Issue.Listing.Entry.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Issue.Listing.Entry {
        let output = try object.parse(&input)
        guard let state = GitHub.API.Issue.State(rawValue: output.3) else { throw .typeMismatch(expected: "state", got: output.3) }
        return GitHub.API.Issue.Listing.Entry(
            number: .init(output.0),
            title: output.1,
            body: output.2.flatMap { $0 } ?? "",
            state: state,
            pull: output.4.flatMap { $0 } != nil,
            labels: output.5.flatMap { $0 } ?? [],
            author: output.6.map { .init($0) }
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Issue.Listing.Entry, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                output.number.underlying,
                output.title,
                .some(output.body),
                output.state.rawValue,
                output.pull ? .some(.some("pull")) : nil,
                .some(output.labels),
                output.author.map(\.underlying)
            ),
            into: &buffer
        )
    }
}

extension GitHub.API.Issue.Listing.Entry: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Issue.Listing.Entry: GitHub.API.Listed {}
