public import Coder
public import JSON

extension GitHub.API.Repository.Slug: JSON.Coded {

    @usableFromInline
    internal static func validated(_ text: String) throws(JSON.Error) -> GitHub.API.Repository.Slug {
        guard let slug = GitHub.API.Repository.Slug(text) else { throw .typeMismatch(expected: "owner/name", got: "\"\(text)\"") }
        return slug
    }

    @usableFromInline
    internal static func text(_ slug: borrowing GitHub.API.Repository.Slug) throws(JSON.Error) -> String {
        slug.description
    }

    @inlinable
    public static var coder: Map<String, GitHub.API.Repository.Slug, JSON.Error>.Coder<JSON.String> {
        Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
    }
}
