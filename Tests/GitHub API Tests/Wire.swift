import GitHub_API
import GitHub_API_Test_Support
import Synchronization

enum Wire {
    struct Asked: Equatable, Sendable {
        var method: HTTP.Method
        var reference: String
        var body: String = ""
        var accept: String?
    }

    static func response(_ status: HTTP.Status, _ body: String = "", headers: [(String, String)] = []) -> HTTP.Router.Response {
        var response = HTTP.Router.Response(status: status)
        for (name, value) in headers {
            response.headers.append(HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value)))
        }
        response.content = body.isEmpty ? nil : [Byte](utf8: body)
        return response
    }

    static func answering(_ status: HTTP.Status, _ body: String = "", headers: [(String, String)] = []) -> GitHub.API {
        GitHub.API(sending: { _ in response(status, body, headers: headers) })
    }

    static func path(_ status: HTTP.Status, _ body: String = "", headers: [(String, String)] = []) -> GitHub.Path {
        GitHub.Path(answering(status, body, headers: headers))
    }

    static func asked(_ call: (GitHub.Path) async throws -> Void) async throws -> Asked {
        // SAFETY: held for one write by the answer and one read after it, and guards only the request it holds.
        let sent = Mutex<Asked?>(nil)
        let api = GitHub.API(sending: { request in
            let asked = Asked(
                method: request.method,
                reference: request.target.reference ?? "",
                body: String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self),
                accept: request.headers[.init(unchecked: "Accept")].first?.text
            )
            sent.withLock { $0 = asked }
            return response(.internalServerError)
        })
        do {
            try await call(GitHub.Path(api))
        } catch is GitHub.Failure {}
        guard let asked = sent.withLock({ $0 }) else { throw GitHub.Failure.unprintable }
        return asked
    }
}
