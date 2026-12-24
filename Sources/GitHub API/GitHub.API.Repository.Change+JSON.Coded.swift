public import JSON

extension GitHub.API.Repository.Change {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("security_and_analysis", GitHub.API.Repository.Security.coder)
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Change.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Change {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Change(security: output)
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Change, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            output.security,
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Change: JSON.Coded {
    public static var coder: Coder { Coder() }
}
