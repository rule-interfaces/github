public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON

extension GitHub {
    public enum RepositoryRule: Hashable, Sendable, JSON.Coded {
        indirect case repositoryRuleCreation(GitHub.RepositoryRuleCreation)
        indirect case repositoryRuleUpdate(GitHub.RepositoryRuleUpdate)
        indirect case repositoryRuleDeletion(GitHub.RepositoryRuleDeletion)
        indirect case repositoryRuleRequiredLinearHistory(GitHub.RepositoryRuleRequiredLinearHistory)
        indirect case repositoryRuleMergeQueue(GitHub.RepositoryRuleMergeQueue)
        indirect case repositoryRuleRequiredDeployments(GitHub.RepositoryRuleRequiredDeployments)
        indirect case repositoryRuleRequiredSignatures(GitHub.RepositoryRuleRequiredSignatures)
        indirect case repositoryRulePullRequest(GitHub.RepositoryRulePullRequest)
        indirect case repositoryRuleRequiredStatusChecks(GitHub.RepositoryRuleRequiredStatusChecks)
        indirect case repositoryRuleNonFastForward(GitHub.RepositoryRuleNonFastForward)
        indirect case repositoryRuleCommitMessagePattern(GitHub.RepositoryRuleCommitMessagePattern)
        indirect case repositoryRuleCommitAuthorEmailPattern(GitHub.RepositoryRuleCommitAuthorEmailPattern)
        indirect case repositoryRuleCommitterEmailPattern(GitHub.RepositoryRuleCommitterEmailPattern)
        indirect case repositoryRuleBranchNamePattern(GitHub.RepositoryRuleBranchNamePattern)
        indirect case repositoryRuleTagNamePattern(GitHub.RepositoryRuleTagNamePattern)
        indirect case repositoryRuleWorkflows(GitHub.RepositoryRuleWorkflows)
        indirect case repositoryRuleCodeScanning(GitHub.RepositoryRuleCodeScanning)
        indirect case repositoryRuleCodeQuality(GitHub.RepositoryRuleCodeQuality)
        indirect case repositoryRuleCodeCoverage(GitHub.RepositoryRuleCodeCoverage)
        indirect case repositoryRuleCopilotCodeReview(GitHub.RepositoryRuleCopilotCodeReview)
        indirect case repositoryRuleLicenseComplianceScanning(GitHub.RepositoryRuleLicenseComplianceScanning)
        indirect case repositoryRuleFilePathRestriction(GitHub.RepositoryRuleFilePathRestriction)
        indirect case repositoryRuleMaxFilePathLength(GitHub.RepositoryRuleMaxFilePathLength)
        indirect case repositoryRuleFileExtensionRestriction(GitHub.RepositoryRuleFileExtensionRestriction)
        indirect case repositoryRuleMaxFileSize(GitHub.RepositoryRuleMaxFileSize)
        case other(JSON)
    }
}

extension GitHub.RepositoryRule {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("creation") { return .repositoryRuleCreation(try GitHub.RepositoryRuleCreation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update") { return .repositoryRuleUpdate(try GitHub.RepositoryRuleUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("deletion") { return .repositoryRuleDeletion(try GitHub.RepositoryRuleDeletion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_linear_history") {
                    return .repositoryRuleRequiredLinearHistory(try GitHub.RepositoryRuleRequiredLinearHistory.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("merge_queue") { return .repositoryRuleMergeQueue(try GitHub.RepositoryRuleMergeQueue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_deployments") { return .repositoryRuleRequiredDeployments(try GitHub.RepositoryRuleRequiredDeployments.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_signatures") { return .repositoryRuleRequiredSignatures(try GitHub.RepositoryRuleRequiredSignatures.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pull_request") { return .repositoryRulePullRequest(try GitHub.RepositoryRulePullRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_status_checks") {
                    return .repositoryRuleRequiredStatusChecks(try GitHub.RepositoryRuleRequiredStatusChecks.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("non_fast_forward") { return .repositoryRuleNonFastForward(try GitHub.RepositoryRuleNonFastForward.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("commit_message_pattern") {
                    return .repositoryRuleCommitMessagePattern(try GitHub.RepositoryRuleCommitMessagePattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("commit_author_email_pattern") {
                    return .repositoryRuleCommitAuthorEmailPattern(try GitHub.RepositoryRuleCommitAuthorEmailPattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("committer_email_pattern") {
                    return .repositoryRuleCommitterEmailPattern(try GitHub.RepositoryRuleCommitterEmailPattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("branch_name_pattern") { return .repositoryRuleBranchNamePattern(try GitHub.RepositoryRuleBranchNamePattern.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tag_name_pattern") { return .repositoryRuleTagNamePattern(try GitHub.RepositoryRuleTagNamePattern.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workflows") { return .repositoryRuleWorkflows(try GitHub.RepositoryRuleWorkflows.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_scanning") { return .repositoryRuleCodeScanning(try GitHub.RepositoryRuleCodeScanning.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_quality") { return .repositoryRuleCodeQuality(try GitHub.RepositoryRuleCodeQuality.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_coverage") { return .repositoryRuleCodeCoverage(try GitHub.RepositoryRuleCodeCoverage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("copilot_code_review") { return .repositoryRuleCopilotCodeReview(try GitHub.RepositoryRuleCopilotCodeReview.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("license_compliance_scanning") {
                    return .repositoryRuleLicenseComplianceScanning(try GitHub.RepositoryRuleLicenseComplianceScanning.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_path_restriction") {
                    return .repositoryRuleFilePathRestriction(try GitHub.RepositoryRuleFilePathRestriction.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("max_file_path_length") { return .repositoryRuleMaxFilePathLength(try GitHub.RepositoryRuleMaxFilePathLength.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_extension_restriction") {
                    return .repositoryRuleFileExtensionRestriction(try GitHub.RepositoryRuleFileExtensionRestriction.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("max_file_size") { return .repositoryRuleMaxFileSize(try GitHub.RepositoryRuleMaxFileSize.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .repositoryRuleCreation(let value): try GitHub.RepositoryRuleCreation.coder.json(value)
                case .repositoryRuleUpdate(let value): try GitHub.RepositoryRuleUpdate.coder.json(value)
                case .repositoryRuleDeletion(let value): try GitHub.RepositoryRuleDeletion.coder.json(value)
                case .repositoryRuleRequiredLinearHistory(let value): try GitHub.RepositoryRuleRequiredLinearHistory.coder.json(value)
                case .repositoryRuleMergeQueue(let value): try GitHub.RepositoryRuleMergeQueue.coder.json(value)
                case .repositoryRuleRequiredDeployments(let value): try GitHub.RepositoryRuleRequiredDeployments.coder.json(value)
                case .repositoryRuleRequiredSignatures(let value): try GitHub.RepositoryRuleRequiredSignatures.coder.json(value)
                case .repositoryRulePullRequest(let value): try GitHub.RepositoryRulePullRequest.coder.json(value)
                case .repositoryRuleRequiredStatusChecks(let value): try GitHub.RepositoryRuleRequiredStatusChecks.coder.json(value)
                case .repositoryRuleNonFastForward(let value): try GitHub.RepositoryRuleNonFastForward.coder.json(value)
                case .repositoryRuleCommitMessagePattern(let value): try GitHub.RepositoryRuleCommitMessagePattern.coder.json(value)
                case .repositoryRuleCommitAuthorEmailPattern(let value): try GitHub.RepositoryRuleCommitAuthorEmailPattern.coder.json(value)
                case .repositoryRuleCommitterEmailPattern(let value): try GitHub.RepositoryRuleCommitterEmailPattern.coder.json(value)
                case .repositoryRuleBranchNamePattern(let value): try GitHub.RepositoryRuleBranchNamePattern.coder.json(value)
                case .repositoryRuleTagNamePattern(let value): try GitHub.RepositoryRuleTagNamePattern.coder.json(value)
                case .repositoryRuleWorkflows(let value): try GitHub.RepositoryRuleWorkflows.coder.json(value)
                case .repositoryRuleCodeScanning(let value): try GitHub.RepositoryRuleCodeScanning.coder.json(value)
                case .repositoryRuleCodeQuality(let value): try GitHub.RepositoryRuleCodeQuality.coder.json(value)
                case .repositoryRuleCodeCoverage(let value): try GitHub.RepositoryRuleCodeCoverage.coder.json(value)
                case .repositoryRuleCopilotCodeReview(let value): try GitHub.RepositoryRuleCopilotCodeReview.coder.json(value)
                case .repositoryRuleLicenseComplianceScanning(let value): try GitHub.RepositoryRuleLicenseComplianceScanning.coder.json(value)
                case .repositoryRuleFilePathRestriction(let value): try GitHub.RepositoryRuleFilePathRestriction.coder.json(value)
                case .repositoryRuleMaxFilePathLength(let value): try GitHub.RepositoryRuleMaxFilePathLength.coder.json(value)
                case .repositoryRuleFileExtensionRestriction(let value): try GitHub.RepositoryRuleFileExtensionRestriction.coder.json(value)
                case .repositoryRuleMaxFileSize(let value): try GitHub.RepositoryRuleMaxFileSize.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
