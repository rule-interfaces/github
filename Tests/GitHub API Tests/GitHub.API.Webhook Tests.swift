import Git
import Testing

@testable import GitHub_API

@Suite
struct `GitHub.API.Webhook Tests` {

    @Test
    func `verifies X-Hub-Signature-256 against the body and the secret`() {
        let body = Array("{}".utf8)
        let header = GitHub.API.Webhook.Signature(of: body, secret: "Jefe").text
        #expect(GitHub.API.Webhook.Signature.verifies(header, body: body, secret: "Jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies(header, body: body, secret: "jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies("sha1=abcd", body: body, secret: "Jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies("sha256=zzzz", body: body, secret: "Jefe"))
    }

    @Test
    func `Project Addition and Workflow.Run.Job id construct cleanly`() {
        let add = GitHub.API.Project.Addition(project: "PVT_1", content: "I_1")
        #expect(add.project == "PVT_1")
        #expect(GitHub.API.Project.Addition.mutation.contains("addProjectV2ItemById"))

        let job = GitHub.API.Workflow.Run.Job(id: 42, name: "build")
        #expect(job.id == 42)
        #expect(job.name == "build")
    }

    static func run(repository: String = "octo/widgets", head: String = "0123456789abcdef0123456789abcdef01234567", id: String = "42") -> [UInt8] {
        Array(
            """
            {"action":"completed","workflow_run":{"id":\(id),"name":"CI","html_url":"https://github.com/octo/widgets/actions/runs/42",\
            "head_branch":"main","head_sha":"\(head)","event":"push","conclusion":"failure"},\
            "repository":{"full_name":"\(repository)","private":false}}
            """.utf8
        )
    }

    @Test func `a workflow_run delivery is read as it stands`() {
        let run = GitHub.API.Webhook.Run(Self.run())
        #expect(
            run
                == GitHub.API.Webhook.Run(
                    action: "completed",
                    repository: GitHub.API.Repository.Slug("octo/widgets")!,
                    private: false,
                    id: 42,
                    workflow: "CI",
                    address: "https://github.com/octo/widgets/actions/runs/42",
                    branch: "main",
                    head: "0123456789abcdef0123456789abcdef01234567",
                    event: "push",
                    conclusion: "failure"
                )
        )
    }

    @Test func `a workflow_run delivery that does not say is private`() {
        let body = Array(#"{"action":"requested","workflow_run":{"id":7,"name":"CI","head_sha":"\#(String(repeating: "ab", count: 32))"},"repository":{"full_name":"octo/widgets"}}"#.utf8)
        let run = GitHub.API.Webhook.Run(body)
        #expect(run?.private == true)
        #expect(run?.conclusion.isEmpty == true && run?.branch == nil)
    }

    @Test(arguments: ["octo/../etc", "octo/..", "octo", "octo/wid gets", "octo/wid?gets", "/widgets"])
    func `a workflow_run delivery with a repository name GitHub does not write is not read`(repository: String) {
        #expect(GitHub.API.Webhook.Run(Self.run(repository: repository)) == nil)
    }

    @Test func `a workflow_run delivery with a commit that is not lowercase hexadecimal, or no run id, is not read`() {
        #expect(GitHub.API.Webhook.Run(Self.run(head: "ABCDEF")) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(head: "main; rm")) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(head: "")) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(head: "abc123")) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(head: String(repeating: "a", count: 41))) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(id: "-1")) == nil)
        #expect(GitHub.API.Webhook.Run(Self.run(id: "\"42\"")) == nil)
        #expect(GitHub.API.Webhook.Run(Array("not json".utf8)) == nil)
    }

    @Test func `an issues delivery is read, and one with a node id GitHub does not write is not`() {
        func body(_ node: String) -> [UInt8] {
            Array(#"{"action":"opened","issue":{"number":12,"node_id":"\#(node)"},"repository":{"full_name":"octo/widgets","name":"widgets"}}"#.utf8)
        }
        #expect(
            GitHub.API.Webhook.Issue(body("I_kwDOA-b_c9=")) == GitHub.API.Webhook.Issue(action: "opened", repository: GitHub.API.Repository.Slug("octo/widgets")!, node: "I_kwDOA-b_c9=", number: 12)
        )
        #expect(GitHub.API.Webhook.Issue(body("I_kw\\\"}")) == nil)
        #expect(GitHub.API.Webhook.Issue(body("")) == nil)
        #expect(GitHub.API.Webhook.Issue(Array("[]".utf8)) == nil)
    }

    @Test func `a signature is the HMAC-SHA-256 of the body with the secret`() {
        let body = Array("what do ya want for nothing?".utf8)
        let signature = "sha256=5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843"
        #expect(GitHub.API.Webhook.Signature(of: body, secret: "Jefe").text == signature)
        #expect(GitHub.API.Webhook.Signature.verifies(signature, body: body, secret: "Jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies(signature, body: body, secret: "jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies(signature, body: body + [0x20], secret: "Jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies("sha256=00", body: body, secret: "Jefe"))
        #expect(!GitHub.API.Webhook.Signature.verifies("", body: body, secret: "Jefe"))
    }

    @Test func `a push delivery is read, and says whether it went to the default branch`() throws {
        func push(ref: String, private: String = #","private":false"#, name: String = "octo/widgets") -> [UInt8] {
            Array(#"{"ref":"\#(ref)","after":"0123456789abcdef0123456789abcdef01234567","repository":{"full_name":"\#(name)","default_branch":"main"\#(`private`)}}"#.utf8)
        }
        let read = GitHub.API.Webhook.Push(push(ref: "refs/heads/main"))
        let main = try Git.Ref.Name("refs/heads/main")
        #expect(
            read
                == GitHub.API.Webhook.Push(
                    ref: main,
                    after: "0123456789abcdef0123456789abcdef01234567",
                    repository: GitHub.API.Repository.Slug("octo/widgets")!,
                    private: false,
                    branch: "main"
                )
        )
        #expect(read?.isDefault == true)
        #expect(GitHub.API.Webhook.Push(push(ref: "refs/heads/other"))?.isDefault == false)
        #expect(GitHub.API.Webhook.Push(push(ref: "refs/tags/main"))?.isDefault == false)
        #expect(GitHub.API.Webhook.Push(push(ref: "refs/heads/main", private: ""))?.private == true)
        #expect(GitHub.API.Webhook.Push(push(ref: "refs/heads/main", name: "octo/..")) == nil)
        #expect(GitHub.API.Webhook.Push(Array("not json".utf8)) == nil)
    }

    static func delivery(_ payload: [UInt8], _ event: GitHub.API.Webhook.Event) -> GitHub.API.Webhook.Deliver.Input {
        .init(String(decoding: payload, as: UTF8.self), signature: .init(of: payload, secret: "invented"), event: event)
    }

    @Test func `a delivery is read as the event it names, and as no other`() throws {
        let run = Self.delivery(Self.run(), .run)
        #expect(try run.run(secret: "invented").id == 42)
        #expect(throws: GitHub.API.Webhook.Failure.unreadable) { try run.issue(secret: "invented") }
        #expect(throws: GitHub.API.Webhook.Failure.mismatch) { try run.run(secret: "other") }

        let body = Array(#"{"action":"opened","issue":{"number":12,"node_id":"I_1"},"repository":{"full_name":"octo/widgets"}}"#.utf8)
        let issue = Self.delivery(body, .issues)
        #expect(try issue.issue(secret: "invented").number == 12)
        #expect(throws: GitHub.API.Webhook.Failure.unreadable) { try issue.run(secret: "invented") }
    }

    @Test func `a job's log that failed is read as its first error and the lines that report one`() throws {
        let log = [
            "2026-12-01T10:20:30.000Z \u{1B}[31m/src/A.swift:1:2: error: cannot find 'x' in scope\u{1B}[0m\r",
            "    | error: quoted source",
            "    `- error: quoted note",
            "Test \"adds\" recorded an issue at A.swift:3:4: Expectation failed",
            "error: Build failed",
            "ok",
        ].joined(separator: "\n")
        let failure = try #require(GitHub.API.Workflow.Run.Job.Log.Failure(log: log))
        #expect(failure.text == "cannot find 'x' in scope")
        #expect(failure.excerpt == ["/src/A.swift:1:2: error: cannot find 'x' in scope", "Test \"adds\" recorded an issue at A.swift:3:4: Expectation failed"])
        #expect(GitHub.API.Workflow.Run.Job.Log.Failure.reported(failure.excerpt[1][...]) == "Test \"adds\": Expectation failed")
        #expect(GitHub.API.Workflow.Run.Job.Log.Failure(log: "all passed") == nil)
        let bare = #"Test "adds" recorded an issue at A.swift:3"#
        #expect(GitHub.API.Workflow.Run.Job.Log.Failure.reported(bare[...]) == #"Test "adds": A.swift:3"#)
    }
}
