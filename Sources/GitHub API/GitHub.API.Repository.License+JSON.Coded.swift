import IETF_RFC_3986
public import JSON

extension GitHub.API.Repository.License {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("key", JSON.String()),
            JSON.Member("name", JSON.String()),
            JSON.Member("spdx_id", JSON.String()),
            JSON.Member("url", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("node_id", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.License.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.License {
        let output = try object.parse(&input)
        return GitHub.API.Repository.License(
            key: output.0,
            name: output.1,
            spdx: output.2,
            url: try GitHub.API.Reading.uri(output.3),
            node: output.4
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.License, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.key, output.name, output.spdx, output.url.map(GitHub.API.Reading.text), output.node),
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.License: JSON.Coded {
    public static var coder: Coder { Coder() }
}
