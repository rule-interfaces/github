public import JSON

extension GitHub.Repository.Change {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("security_and_analysis", GitHub.Repository.Security.coder)
        )

        public init() {}
    }
}

extension GitHub.Repository.Change.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Repository.Change {
        let output = try object.parse(&input)
        return GitHub.Repository.Change(security: output)
    }

    public func serialize(_ output: borrowing GitHub.Repository.Change, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            output.security,
            into: &buffer
        )
    }
}

extension GitHub.Repository.Change: JSON.Coded {
    public static var coder: Coder { Coder() }
}
