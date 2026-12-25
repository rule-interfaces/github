import GitHub_API
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Testing

extension GitHub.API.Test.Integration {
    static let configurations: @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response = { request in
        switch request.target.reference {
        case "/repos/rule-interfaces/github-api/code-security-configuration":
            response(
                .ok,
                #"{"status":"enforced","configuration":{"id":315875,"target_type":"organization","name":"rule","advanced_security":"secret_protection","dependabot_alerts":"not_set","code_scanning_default_setup_options":{"runner_type":"not_set","runner_label":null},"secret_scanning":"enabled","enforcement":"enforced","private_vulnerability_reporting":"enabled"}}"#
            )

        case "/repos/rule-codes/github/code-security-configuration":
            response(.noContent, "")

        default:
            response(.notFound, #"{"message":"Not Found","documentation_url":"https://docs.github.com/rest","status":"404"}"#)
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a repository's security configuration is read with the state of its attachment`() async throws {
        let github = GitHub.API(sending: Self.configurations)

        #expect(
            try await github.repositories.configuration(.init(owner: "rule-interfaces", name: "github-api"))
                == GitHub.API.Repository.Security.Attachment(
                    state: .enforced,
                    configuration: .init(
                        id: 315875,
                        name: "rule",
                        enforcement: "enforced",
                        secretScanning: .enabled,
                        privateReporting: .enabled
                    )
                )
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `a repository without a security configuration answers with none`() async throws {
        let github = GitHub.API(sending: Self.configurations)

        #expect(try await github.repositories.configuration(Self.slug) == nil)
    }

    @Test(.timeLimit(.minutes(1)))
    func `a refused security configuration, in an answer written by hand, is a failure and never none`() async {
        let github = GitHub.API(sending: Self.configurations)

        await #expect(throws: GitHub.API.Failure.refused(.init(message: "Not Found", documentation: "https://docs.github.com/rest"), .notFound)) {
            try await github.repositories.configuration(.init(owner: "rule-codes", name: "absent"))
        }
    }
}

extension GitHub.API.Test.Unit {
    @Test(.timeLimit(.minutes(1)))
    func `a state the type has no constant for is kept, and the answers are written as GitHub writes them`() throws {
        let attachment = GitHub.API.Repository.Security.Attachment(
            state: .init(rawValue: "queued_elsewhere"),
            configuration: .init(id: 1, name: "n", enforcement: "unenforced", secretScanning: .disabled, privateReporting: .unset)
        )
        let reply = GitHub.API.Repository.Security.Attachment.Reply()
        for value in [attachment, nil] {
            var written = HTTP.Router.Response(status: .ok)
            try reply.serialize(.right(value), into: &written)
            #expect(try reply.parse(&written) == .right(value))
        }
    }
}
