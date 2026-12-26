import IETF_RFC_3986
import IETF_RFC_8288
import IETF_RFC_9110

extension GitHub.API.Page {
    @frozen public struct Listed<Element> {
        public let elements: [Element]
        public let next: Int64?

        public init(_ elements: [Element], next: Int64?) {
            self.elements = elements
            self.next = next
        }
    }
}

extension GitHub.API.Page.Listed {
    public init(_ elements: [Element], link: String?) throws(GitHub.Failure) {
        self.init(elements, next: try GitHub.API.Page.next(link))
    }
}

extension GitHub.API.Page.Listed: Sendable where Element: Sendable {}

extension GitHub.API.Page {
    public static func next(_ link: String?) throws(GitHub.Failure) -> Int64? {
        guard let link else { return nil }
        let links: [IETF.RFC.`8288`.Link]
        do throws(IETF.RFC.`9110`.Field.Error) {
            let field = IETF.RFC.`9110`.Field(name: .init(unchecked: "Link"), value: try .init(link))
            do throws(IETF.RFC.`8288`.Link.Parse.Error) {
                links = try IETF.RFC.`8288`.Link.Parse()([field])
            } catch {
                throw IETF.RFC.`9110`.Field.Error.invalidFieldValue(value: link, reason: "\(error)")
            }
        } catch {
            throw .unreadable
        }
        guard let next = links.first(where: { $0.relations.contains(.next) }) else { return nil }
        guard let number = next.target.query?.first(for: "page").flatMap({ Int64($0) }), number > 0 else { throw .unreadable }
        return number
    }
}
