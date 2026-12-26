public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReposOneDay: ReposOneDay.Interface, Sendable {
        public protocol Interface {
            func get(
                enterprise: Swift.String,
                _ query: GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotUsageMetricsminusOneDayReport?>
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "copilot/metrics/reports/repos-1-day"
        HTTP.Query.form(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.CopilotUsageMetricsminusOneDayReport.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.CopilotUsageMetricsminusOneDayReport.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var day: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(day: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.day = day
        }
    }
}
