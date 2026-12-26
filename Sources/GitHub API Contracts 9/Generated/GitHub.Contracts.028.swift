public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(enterprise: Swift.String) async throws(GitHub.Failure) -> GitHub.CopilotUsageMetrics28DayReport
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day.Latest: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "copilot/metrics/reports/enterprise-28-day/latest"
    }
}
