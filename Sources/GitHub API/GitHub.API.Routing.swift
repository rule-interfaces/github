import Coder
import HTTP
import HTTP_Router
import IETF_RFC_3339
import IETF_RFC_9110

extension GitHub.API {
    enum Routing {}
}

extension GitHub.API.Routing {
    static func name(
        printable: @escaping @Sendable (String) -> Bool = { _ in true }
    ) -> some HTTP.Router.`Protocol`<String> {
        HTTP.Segment.Value<String>().map(
            to: { text throws(HTTP.Router.Error) -> String in
                guard proper(text) else { throw .mismatch }
                return text
            },
            from: { text throws(HTTP.Router.Error) -> String in
                guard proper(text), printable(text) else { throw .unprintable }
                return text
            }
        )
    }

    static var names: some HTTP.Router.`Protocol`<String> {
        HTTP.Segments.Value<String>().map(
            to: { segments throws(HTTP.Router.Error) -> String in
                guard segments.allSatisfy(proper) else { throw .mismatch }
                return segments.joined(separator: "/")
            },
            from: { text throws(HTTP.Router.Error) -> [String] in
                guard let segments = names(text), segments.allSatisfy({ safe($0, dots: true) }) else { throw .unprintable }
                return segments
            }
        )
    }

    static var range: some HTTP.Router.`Protocol`<Pair<String, String>> {
        names.map(
            to: { text throws(HTTP.Router.Error) -> Pair<String, String> in
                guard let dots = text.firstRange(of: "...") else { throw .mismatch }
                let base = String(text[..<dots.lowerBound])
                let head = String(text[dots.upperBound...])
                guard names(base) != nil, names(head) != nil else { throw .mismatch }
                return Pair(base, head)
            },
            from: { ends throws(HTTP.Router.Error) -> String in
                guard names(ends.first) != nil, names(ends.second) != nil, !ends.first.contains("...") else { throw .unprintable }
                return ends.first + "..." + ends.second
            }
        )
    }

    static func time(_ name: String) -> some HTTP.Router.`Protocol`<IETF.RFC.`3339`.DateTime?> {
        HTTP.Query.Field<String>.Optional(name).map(
            to: { text throws(HTTP.Router.Error) -> IETF.RFC.`3339`.DateTime? in
                guard let text else { return nil }
                do throws(IETF.RFC.`3339`.DateTime.Error) {
                    return try IETF.RFC.`3339`.DateTime(text)
                } catch {
                    throw .malformed
                }
            },
            from: { time in time.map { "\($0)" } }
        )
    }
}

extension GitHub.API.Routing {
    static func proper(_ segment: String) -> Bool {
        !segment.isEmpty && segment != "." && segment != ".."
    }

    static func names(_ text: String) -> [String]? {
        let segments = text.split(separator: "/", omittingEmptySubsequences: false).map(String.init)
        guard !segments.isEmpty, segments.allSatisfy(proper) else { return nil }
        return segments
    }

    static func safe(_ text: String, dots: Bool) -> Bool {
        !text.isEmpty
            && text.utf8.allSatisfy { byte in
                (byte >= 0x30 && byte <= 0x39) || ((byte | 0x20) >= 0x61 && (byte | 0x20) <= 0x7A) || byte == 0x2D
                    || (dots && (byte == 0x2E || byte == 0x5F))
            }
    }
}
