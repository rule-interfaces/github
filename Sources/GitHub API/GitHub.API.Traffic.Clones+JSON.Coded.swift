public import JSON

extension GitHub.API.Traffic.Clones {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("count", GitHub.API.Reading.Count()),
            JSON.Member("uniques", GitHub.API.Reading.Count()),
            JSON.Member("clones", JSON.Array(GitHub.API.Traffic.Sample.coder))
        )

        public init() {}
    }
}

extension GitHub.API.Traffic.Clones.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Traffic.Clones {
        let output = try object.parse(&input)
        return GitHub.API.Traffic.Clones(count: output.0, uniques: output.1, clones: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Traffic.Clones, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.count, output.uniques, output.clones),
            into: &buffer
        )
    }
}

extension GitHub.API.Traffic.Clones: JSON.Coded {
    public static var coder: Coder { Coder() }
}
