import IETF_RFC_3986
public import JSON

extension GitHub.API.Traffic.Path {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("path", JSON.String()),
            JSON.Member("title", JSON.String()),
            JSON.Member("count", GitHub.API.Reading.Count()),
            JSON.Member("uniques", GitHub.API.Reading.Count())
        )

        public init() {}
    }
}

extension GitHub.API.Traffic.Path.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Traffic.Path {
        let output = try object.parse(&input)
        let path: IETF.RFC.`3986`.URI.Path
        do throws(IETF.RFC.`3986`.URI.Path.Error) {
            path = try IETF.RFC.`3986`.URI.Path(output.0)
        } catch {
            throw .typeMismatch(expected: "path", got: output.0)
        }
        return GitHub.API.Traffic.Path(path: path, title: output.1, count: output.2, uniques: output.3)
    }

    public func serialize(_ output: borrowing GitHub.API.Traffic.Path, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (GitHub.API.Reading.text(output.path), output.title, output.count, output.uniques),
            into: &buffer
        )
    }
}

extension GitHub.API.Traffic.Path: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Traffic.Path: GitHub.API.Listed {}
