public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func repositories(
                _ page: GitHub.API.Organization.Repositories
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Organization.Repositories, GitHub.API.Repository.Summary>

            func rulesets(_ organization: GitHub.API.Organization.Name) async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.Ruleset>

            func protect(_ organization: GitHub.API.Organization.Name, _ ruleset: GitHub.API.Ruleset.Draft) async throws(GitHub.API.Failure)

            func replace(_ organization: GitHub.API.Organization.Name, ruleset: UInt64, _ draft: GitHub.API.Ruleset.Draft) async throws(GitHub.API.Failure)

            func create(_ organization: GitHub.API.Organization.Name, _ repository: GitHub.API.Repository.Draft) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Metadata
        }
    }
}

extension GitHub.API.Organizations: HTTP.Interface {}
