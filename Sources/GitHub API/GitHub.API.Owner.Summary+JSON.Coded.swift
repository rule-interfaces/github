import IETF_RFC_3986
public import JSON
import Tagged

extension GitHub.API.Owner.Summary {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("login", JSON.String()),
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("node_id", JSON.String()),
            JSON.Member("avatar_url", JSON.String()),
            JSON.Member("gravatar_id", JSON.String()),
            JSON.Member("url", JSON.String()),
            JSON.Member("html_url", JSON.String()),
            JSON.Member("type", JSON.String()),
            JSON.Member("site_admin", JSON.Bool())
        )

        public init() {}
    }
}

extension GitHub.API.Owner.Summary.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Owner.Summary {
        let output = try object.parse(&input)
        return GitHub.API.Owner.Summary(
            id: .init(output.1),
            login: .init(output.0),
            node: output.2,
            avatar: try GitHub.API.Reading.uri(output.3),
            gravatar: output.4,
            url: try GitHub.API.Reading.uri(output.5),
            html: try GitHub.API.Reading.uri(output.6),
            type: output.7,
            isSiteAdmin: output.8
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Owner.Summary, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                output.login.underlying,
                output.id.underlying,
                output.node,
                GitHub.API.Reading.text(output.avatar),
                output.gravatar,
                GitHub.API.Reading.text(output.url),
                GitHub.API.Reading.text(output.html),
                output.type,
                output.isSiteAdmin
            ),
            into: &buffer
        )
    }
}

extension GitHub.API.Owner.Summary: JSON.Coded {
    public static var coder: Coder { Coder() }
}
