import IETF_RFC_3339
public import JSON

extension GitHub.API.Traffic.Sample {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("timestamp", JSON.String()),
            JSON.Member("count", GitHub.API.Reading.Count()),
            JSON.Member("uniques", GitHub.API.Reading.Count())
        )

        public init() {}
    }
}

extension GitHub.API.Traffic.Sample.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Traffic.Sample {
        let output = try object.parse(&input)
        return GitHub.API.Traffic.Sample(timestamp: try GitHub.API.Reading.time(output.0), count: output.1, uniques: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Traffic.Sample, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.API.Reading.text(output.timestamp), output.count, output.uniques),
            into: &buffer
        )
    }
}

extension GitHub.API.Traffic.Sample: JSON.Coded {
    public static var coder: Coder { Coder() }
}
