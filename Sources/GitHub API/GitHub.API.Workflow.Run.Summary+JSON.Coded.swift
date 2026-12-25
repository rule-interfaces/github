import Git
import IETF_RFC_3339
public import JSON
import Tagged

extension GitHub.API.Workflow.Run.Summary {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("status", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("conclusion", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("head_sha", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("workflow_id", JSON.Optional(GitHub.API.Reading.Count()), absent: .some(nil)),
            JSON.Member("event", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("name", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("head_branch", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("created_at", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("html_url", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("run_attempt", JSON.Optional(GitHub.API.Reading.Count()), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Workflow.Run.Summary.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Workflow.Run.Summary {
        let output = try object.parse(&input)
        return GitHub.API.Workflow.Run.Summary(
            id: .init(output.0),
            status: output.1.flatMap(GitHub.API.Workflow.Run.Status.init(rawValue:)),
            conclusion: output.2,
            head: output.3,
            workflow: output.4,
            event: output.5,
            name: output.6,
            branch: try output.7.flatMap { $0.isEmpty ? nil : $0 }.map(GitHub.API.Reading.branch),
            created: try GitHub.API.Reading.moment(output.8),
            address: output.9,
            attempt: output.10
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Workflow.Run.Summary, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                output.id.underlying, output.status?.rawValue, output.conclusion, output.head, output.workflow, output.event,
                output.name, output.branch?.description, output.created.map(GitHub.API.Reading.text), output.address, output.attempt
            ),
            into: &buffer
        )
    }
}

extension GitHub.API.Workflow.Run.Summary: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Workflow.Run.Summary: GitHub.API.Listed {}
