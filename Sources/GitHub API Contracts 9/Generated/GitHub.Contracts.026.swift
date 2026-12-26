public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeSecurity: CodeSecurity.Interface, Sendable {
        public protocol Interface {
            var configurations: GitHubContracts9.Enterprises.CodeSecurity.Configurations { get }
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity: HTTP.Interface {}
