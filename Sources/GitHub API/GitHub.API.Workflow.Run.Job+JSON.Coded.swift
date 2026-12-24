import IETF_RFC_3339
public import JSON

extension GitHub.API.Workflow.Run.Job {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", JSON.Optional(GitHub.API.Reading.Count()), absent: .some(nil)),
            JSON.Member("name", JSON.String()),
            JSON.Member("created_at", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("started_at", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("completed_at", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("conclusion", GitHub.API.Reading.Text(), absent: .some(nil)),
            JSON.Member("runner_name", GitHub.API.Reading.Text(), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Workflow.Run.Job.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Workflow.Run.Job {
        let output = try object.parse(&input)
        return GitHub.API.Workflow.Run.Job(
            id: output.0,
            name: output.1,
            queued: try GitHub.API.Reading.moment(output.2),
            started: try GitHub.API.Reading.moment(output.3),
            completed: try GitHub.API.Reading.moment(output.4),
            conclusion: output.5.flatMap(GitHub.API.Workflow.Run.Job.Conclusion.init(rawValue:)),
            runner: output.6
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Workflow.Run.Job, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (
                output.id,
                output.name,
                output.queued.map(GitHub.API.Reading.text),
                output.started.map(GitHub.API.Reading.text),
                output.completed.map(GitHub.API.Reading.text),
                output.conclusion?.rawValue,
                output.runner
            ),
            into: &buffer
        )
    }
}

extension GitHub.API.Workflow.Run.Job: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Workflow.Run.Job: GitHub.API.Listed {}
