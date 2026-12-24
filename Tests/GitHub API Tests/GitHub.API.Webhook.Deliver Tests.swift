import Git
import GitHub_API
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Testing

extension GitHub.API.Webhook {
    @Suite
    struct Test {
        @Suite
        struct Integration {}
    }
}

extension GitHub.API.Webhook.Test.Integration {
    static let secret = "invented"

    static let payload = #"{"ref":"refs/heads/main","after":"abc","repository":{"full_name":"rule-codes/github","private":false,"default_branch":"main"}}"#

    static func served(into pushes: Interface.Recording<GitHub.API.Webhook.Push>) -> GitHub.API.Webhook {
        GitHub.API.Webhook(deliver: { delivery throws(GitHub.API.Failure) in
            do throws(GitHub.API.Webhook.Failure) {
                pushes.record(try delivery.push(secret: secret))
            } catch {
                throw .refused(.init(message: "signature"), .badRequest)
            }
        })
    }

    @Test(.timeLimit(.minutes(1)))
    func `a signed delivery printed by the webhook's router is answered by the served interface`() async throws {
        let pushes = Interface.Recording<GitHub.API.Webhook.Push>()
        let signature = GitHub.API.Webhook.Signature(of: Array(Self.payload.utf8), secret: Self.secret)
        let request = try GitHub.API.Webhook.router.request(for: .deliver(Self.payload, signature: signature, event: .push))

        #expect(request.target.reference == "/webhook")
        #expect(request.headers[GitHub.API.Webhook.Signature.field].first?.text == signature.text)
        #expect(request.headers[GitHub.API.Webhook.Event.field].first?.text == "push")
        #expect(await HTTP.answer(request, with: Self.served(into: pushes)).status == .noContent)
        let main = try Git.Ref.Name("refs/heads/main")
        #expect(
            pushes.calls == [GitHub.API.Webhook.Push(ref: main, after: "abc", repository: .init(owner: "rule-codes", name: "github"), private: false, branch: "main")]
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `a delivery whose body was changed is refused and reaches no one`() async throws {
        let pushes = Interface.Recording<GitHub.API.Webhook.Push>()
        let signature = GitHub.API.Webhook.Signature(of: Array(Self.payload.utf8), secret: Self.secret)
        let request = try GitHub.API.Webhook.router.request(for: .deliver(Self.payload + " ", signature: signature, event: .push))

        #expect(await HTTP.answer(request, with: Self.served(into: pushes)).status == .badRequest)
        #expect(pushes.isEmpty)
    }

    @Test(.timeLimit(.minutes(1)))
    func `a delivery posted where a product mounts the webhook is answered, and another method is not allowed`() async throws {
        let pushes = Interface.Recording<GitHub.API.Webhook.Push>()
        let signature = GitHub.API.Webhook.Signature(of: Array(Self.payload.utf8), secret: Self.secret)
        let printed = try GitHub.API.Webhook.router.request(for: .deliver(Self.payload, signature: signature, event: .push))
        let mounted = HTTP.Router.Request(method: .post, target: .init(unchecked: "/hooks/github"), headers: printed.headers, content: printed.content)

        #expect(await GitHub.API.Webhook.answer(mounted, with: Self.served(into: pushes)).status == .noContent)
        #expect(pushes.calls.count == 1)
        let fetched = HTTP.Router.Request(method: .get, target: .init(unchecked: "/hooks/github"), headers: printed.headers, content: nil)
        #expect(await GitHub.API.Webhook.answer(fetched, with: Self.served(into: pushes)).status == .methodNotAllowed)
        #expect(pushes.calls.count == 1)
    }
}
