import Email
import IETF_RFC_3339
import IETF_RFC_3986
public import JSON
import Tagged

extension GitHub.API.User.Profile {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("login", JSON.String()),
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("name", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("email", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("avatar_url", JSON.String()),
            JSON.Member("bio", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("company", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("blog", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("location", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("public_repos", GitHub.API.Reading.Count()),
            JSON.Member("public_gists", GitHub.API.Reading.Count()),
            JSON.Member("followers", GitHub.API.Reading.Count()),
            JSON.Member("following", GitHub.API.Reading.Count()),
            JSON.Member("created_at", JSON.String()),
            JSON.Member("updated_at", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.User.Profile.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.User.Profile {
        let output = try object.parse(&input)
        let email = output.3.flatMap { $0.isEmpty ? nil : $0 }
        return GitHub.API.User.Profile(
            id: .init(output.1),
            login: .init(output.0),
            name: output.2,
            email: try email.map(GitHub.API.Reading.address),
            avatar: try GitHub.API.Reading.uri(output.4),
            bio: output.5,
            company: output.6,
            blog: output.7,
            location: output.8,
            repositories: output.9,
            gists: output.10,
            followers: output.11,
            following: output.12,
            created: try GitHub.API.Reading.time(output.13),
            updated: try GitHub.API.Reading.time(output.14)
        )
    }

    public func serialize(_ output: borrowing GitHub.API.User.Profile, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                output.login.underlying,
                output.id.underlying,
                output.name,
                output.email.map(GitHub.API.Reading.text),
                GitHub.API.Reading.text(output.avatar),
                output.bio,
                output.company,
                output.blog,
                output.location,
                output.repositories,
                output.gists,
                output.followers,
                output.following,
                GitHub.API.Reading.text(output.created),
                GitHub.API.Reading.text(output.updated)
            ),
            into: &buffer
        )
    }
}

extension GitHub.API.User.Profile: JSON.Coded {
    public static var coder: Coder { Coder() }
}
