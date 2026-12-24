import Byte
import Coder
import Either
import Git
import HTTP
import HTTP_Router
import IETF_RFC_3986
import IETF_RFC_9110
import Testing

@testable import GitHub_API

enum `GitHub.Reply Tests` {}

extension `GitHub.Reply Tests` {
    @Suite("`GitHub.Reply Tests`.Unit")
    struct Unit {
        static func trip<Reply: Coding>(
            _ reply: Reply,
            _ value: borrowing Reply.Output,
            over status: IETF.RFC.`9110`.Status = .ok
        ) throws where Reply.Input == HTTP.Router.Response, Reply.Buffer == HTTP.Router.Response, Reply.Output: Equatable {
            var response = HTTP.Router.Response(status: status)
            try reply.serialize(value, into: &response)
            #expect(try reply.parse(&response) == value)
        }

        @Test
        func `a list is written with its next page, under its member when it has one`() throws {
            let branches = GitHub.API.List<GitHub.API.Branch.Page, GitHub.API.Branch.Summary>(
                items: [.init(name: "main", commit: try Git.Object.ID("a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1"), protected: true)],
                next: .init(number: .first, size: .maximum)
            )
            try Self.trip(GitHub.API.List<GitHub.API.Branch.Page, GitHub.API.Branch.Summary>.Reply(), branches)
            let workflows = GitHub.API.List<GitHub.API.Workflow.Page, GitHub.API.Workflow.Summary>(
                items: [.init(id: 7, name: "CI", path: "ci.yml", state: "active")]
            )
            try Self.trip(GitHub.API.List<GitHub.API.Workflow.Page, GitHub.API.Workflow.Summary>.Reply(), workflows)
            try Self.trip(
                GitHub.API.List<GitHub.API.Repository.Runs, GitHub.API.Workflow.Run.Summary>.Reply(),
                .init(items: [])
            )
            try Self.trip(GitHub.API.List<GitHub.API.Workflow.Run.Jobs, GitHub.API.Workflow.Run.Job>.Reply(), .init(items: []))
        }

        @Test
        func `a refusal is written as GitHub refuses`() throws {
            try Self.trip(
                GitHub.API.OAuth.Exchange.Refusal(),
                .forbidden(.init(error: "bad_verification_code", detail: "d", uri: .init(unchecked: "https://docs.github.com")))
            )
            try Self.trip(GitHub.API.OAuth.Exchange.Refusal(), .forbidden(.init(error: "e", detail: nil, uri: nil)))
            try Self.trip(GitHub.API.OAuth.Exchange.Refusal(), .refused(.init(message: "Not Found"), .notFound))
            try Self.trip(GitHub.API.Project.Refusal(), .query([.init(message: "no", type: "FORBIDDEN"), .init(message: "n")]))
            try Self.trip(GitHub.API.Project.Refusal(), .refused(.init(message: "Not Found"), .notFound))
        }

        @Test
        func `a collaborator's answers are written as their statuses`() throws {
            let refused = GitHub.API.Failure.refused(.init(message: "Forbidden"), .forbidden)
            try Self.trip(GitHub.API.Repository.Collaborator.Addition(), .right(.invited))
            try Self.trip(GitHub.API.Repository.Collaborator.Addition(), .right(.existing))
            try Self.trip(GitHub.API.Repository.Collaborator.Addition(), .left(refused))
            try Self.trip(GitHub.API.Repository.Collaborator.Membership(), .right(true))
            try Self.trip(GitHub.API.Repository.Collaborator.Membership(), .right(false))
            try Self.trip(GitHub.API.Repository.Collaborator.Membership(), .left(refused))
        }

        @Test
        func `a zipball and a log are written as bytes or as a move`() throws {
            let moved = IETF.RFC.`3986`.URI(unchecked: "https://codeload.example/main")
            try Self.trip(GitHub.API.Repository.Zipball.Answer.Reply(), .bytes([Byte](utf8: "PK")))
            try Self.trip(GitHub.API.Repository.Zipball.Answer.Reply(), .moved(moved))
            try Self.trip(GitHub.API.Workflow.Run.Job.Log.Answer.Reply(), .text("line 1"))
            try Self.trip(GitHub.API.Workflow.Run.Job.Log.Answer.Reply(), .moved(moved))

            var empty = HTTP.Router.Response(status: .ok)
            #expect(try GitHub.API.Repository.Zipball.Answer.Reply().parse(&empty) == .bytes([]))
            #expect(try GitHub.API.Workflow.Run.Job.Log.Answer.Reply().parse(&empty) == .text(""))
            var lost = HTTP.Router.Response(status: .found)
            #expect(throws: HTTP.Router.Error.malformed) { try GitHub.API.Workflow.Run.Job.Log.Answer.Reply().parse(&lost) }
        }

        @Test
        func `a call that was not sent is unreachable`() {
            struct Lost: Swift.Error {}
            #expect(GitHub.API.Failure.unreachable(Lost()) == .unreachable)
        }

        @Test
        func `a traversal's order is applied to the elements read`() {
            #expect(GitHub.API.Traversal.Order<Int> { $0.reversed() }([1, 2]) == [2, 1])
            #expect(GitHub.API.Traversal.Order<Int>.server([1, 2]) == [1, 2])
        }
    }
}
