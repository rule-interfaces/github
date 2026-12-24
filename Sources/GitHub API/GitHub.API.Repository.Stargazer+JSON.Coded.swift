import IETF_RFC_3339
public import JSON

extension GitHub.API.Repository.Stargazer {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("starred_at", JSON.String()),
            JSON.Member("user", GitHub.API.User.Summary.coder)
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Stargazer.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Stargazer {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Stargazer(user: output.1, starred: try GitHub.API.Reading.time(output.0))
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Stargazer, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.API.Reading.text(output.starred), output.user),
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Stargazer: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Repository.Stargazer: GitHub.API.Listed {}
