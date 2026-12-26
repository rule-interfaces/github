public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeSecurity: CodeSecurity.Interface, Sendable {
        public protocol Interface {
            var configurations: GitHubContracts2.Orgs.CodeSecurity.Configurations { get }
        }
    }
}

extension GitHubContracts2.Orgs.CodeSecurity: HTTP.Interface {}
