public import JSON

extension GitHub.API.Traffic.Referrer {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("referrer", JSON.String()),
            JSON.Member("count", GitHub.API.Reading.Count()),
            JSON.Member("uniques", GitHub.API.Reading.Count())
        )

        public init() {}
    }
}

extension GitHub.API.Traffic.Referrer.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Traffic.Referrer {
        let output = try object.parse(&input)
        return GitHub.API.Traffic.Referrer(referrer: output.0, count: output.1, uniques: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Traffic.Referrer, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.referrer, output.count, output.uniques),
            into: &buffer
        )
    }
}

extension GitHub.API.Traffic.Referrer: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Traffic.Referrer: GitHub.API.Listed {}
