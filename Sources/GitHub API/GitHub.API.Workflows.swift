public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            func list(
                _ page: GitHub.API.Workflow.Page
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Workflow.Page, GitHub.API.Workflow.Summary>

            func dispatch(
                _ repository: GitHub.API.Repository.Slug,
                workflow: GitHub.API.Workflow.Identifier,
                _ trigger: GitHub.API.Workflow.Trigger
            ) async throws(GitHub.API.Failure)

            func jobs(
                _ page: GitHub.API.Workflow.Run.Jobs
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Workflow.Run.Jobs, GitHub.API.Workflow.Run.Job>

            func runs(
                _ page: GitHub.API.Workflow.Runs
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Workflow.Runs, GitHub.API.Workflow.Run.Summary>

            func branch(
                _ page: GitHub.API.Repository.Runs
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Repository.Runs, GitHub.API.Workflow.Run.Summary>

            func summary(_ repository: GitHub.API.Repository.Slug, run: UInt64) async throws(GitHub.API.Failure) -> GitHub.API.Workflow.Run.Summary

            func rerun(_ repository: GitHub.API.Repository.Slug, run: UInt64) async throws(GitHub.API.Failure)

            func log(_ repository: GitHub.API.Repository.Slug, job: UInt64) async throws(GitHub.API.Failure) -> GitHub.API.Workflow.Run.Job.Log.Answer
        }
    }
}

extension GitHub.API.Workflows: HTTP.Interface {}
