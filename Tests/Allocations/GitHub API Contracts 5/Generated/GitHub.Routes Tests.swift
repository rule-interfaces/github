#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts5.Repos.CheckRuns.Annotations.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CheckRuns.Annotations.List.route) }
            Self.record("GitHubContracts5.Repos.CheckRuns.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckRuns.Create.route) }
            Self.record("GitHubContracts5.Repos.CheckRuns.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckRuns.Get.route) }
            Self.record("GitHubContracts5.Repos.CheckRuns.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckRuns.Update.route) }
            Self.record("GitHubContracts5.Repos.CheckRuns.Rerequest.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CheckRuns.Rerequest.route) }
            Self.record("GitHubContracts5.Repos.CheckSuites.Preferences.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckSuites.Preferences.Update.route) }
            Self.record("GitHubContracts5.Repos.CheckSuites.CheckRuns.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CheckSuites.CheckRuns.List.route) }
            Self.record("GitHubContracts5.Repos.CheckSuites.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckSuites.Create.route) }
            Self.record("GitHubContracts5.Repos.CheckSuites.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CheckSuites.Get.route) }
            Self.record("GitHubContracts5.Repos.CheckSuites.Rerequest.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CheckSuites.Rerequest.route) }
            Self.record("GitHubContracts5.Repos.CodeQuality.Findings.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeQuality.Findings.List.route) }
            Self.record("GitHubContracts5.Repos.CodeQuality.Findings.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeQuality.Findings.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeQuality.Setup.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeQuality.Setup.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeQuality.Setup.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeQuality.Setup.Update.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.AgenticAutofixes.Create.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.AiScan.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.AiScan.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.AiScan.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.AiScan.Update.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Commits.Create.route)
            }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Autofix.Create.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Instances.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Instances.List.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.List.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Alerts.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Alerts.Update.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Analyses.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Analyses.List.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Analyses.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Analyses.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Analyses.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Analyses.Delete.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.Databases.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.Databases.List.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Delete.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos.Get.route", expected: 5) {
                Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos.Get.route)
            }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Create.route)
            }
            Self.record("GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Get.route)
            }
            Self.record("GitHubContracts5.Repos.CodeScanning.DefaultSetup.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.DefaultSetup.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.DefaultSetup.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.DefaultSetup.Update.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Sarifs.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Sarifs.Create.route) }
            Self.record("GitHubContracts5.Repos.CodeScanning.Sarifs.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeScanning.Sarifs.Get.route) }
            Self.record("GitHubContracts5.Repos.CodeSecurityConfiguration.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.CodeSecurityConfiguration.Get.route) }
            Self.record("GitHubContracts5.Repos.Codeowners.Errors.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codeowners.Errors.Get.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Devcontainers.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Devcontainers.List.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Machines.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Machines.List.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.New.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.New.Get.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.PermissionsCheck.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.PermissionsCheck.Get.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Secrets.List.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Secrets.Get.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Secrets.Replace.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Secrets.Delete.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.List.route) }
            Self.record("GitHubContracts5.Repos.Codespaces.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Codespaces.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts5.Repos.Collaborators.Permission.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Collaborators.Permission.Get.route) }
            Self.record("GitHubContracts5.Repos.Collaborators.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Collaborators.List.route) }
            Self.record("GitHubContracts5.Repos.Collaborators.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Collaborators.Get.route) }
            Self.record("GitHubContracts5.Repos.Collaborators.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Collaborators.Replace.route) }
            Self.record("GitHubContracts5.Repos.Collaborators.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Collaborators.Delete.route) }
            Self.record("GitHubContracts5.Repos.Comments.Reactions.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Comments.Reactions.List.route) }
            Self.record("GitHubContracts5.Repos.Comments.Reactions.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Comments.Reactions.Create.route) }
            Self.record("GitHubContracts5.Repos.Comments.Reactions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Comments.Reactions.Delete.route) }
            Self.record("GitHubContracts5.Repos.Comments.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Comments.List.route) }
            Self.record("GitHubContracts5.Repos.Comments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Comments.Get.route) }
            Self.record("GitHubContracts5.Repos.Comments.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Comments.Update.route) }
            Self.record("GitHubContracts5.Repos.Comments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Comments.Delete.route) }
            Self.record("GitHubContracts5.Repos.Commits.BranchesWhereHead.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.BranchesWhereHead.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.Comments.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.Comments.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.Comments.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.Comments.Create.route) }
            Self.record("GitHubContracts5.Repos.Commits.Pulls.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.Pulls.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.CheckRuns.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.CheckRuns.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.CheckSuites.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.CheckSuites.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.Status.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.Status.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.Statuses.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Commits.Statuses.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Commits.List.route) }
            Self.record("GitHubContracts5.Repos.Commits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Commits.Get.route) }
            Self.record("GitHubContracts5.Repos.Community.Profile.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Community.Profile.Get.route) }
            Self.record("GitHubContracts5.Repos.Compare.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Compare.Get.route) }
            Self.record("GitHubContracts5.Repos.Contents.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Contents.Get.route) }
            Self.record("GitHubContracts5.Repos.Contents.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Contents.Replace.route) }
            Self.record("GitHubContracts5.Repos.Contents.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Contents.Delete.route) }
            Self.record("GitHubContracts5.Repos.Contributors.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Contributors.List.route) }
            Self.record("GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Get.route) }
            Self.record("GitHubContracts5.Repos.Copilot.CodeReview.Settings.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Copilot.CodeReview.Settings.Get.route) }
            Self.record("GitHubContracts5.Repos.Copilot.CodeReview.Settings.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Copilot.CodeReview.Settings.Update.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Alerts.List.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Alerts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Alerts.Get.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Alerts.Update.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Alerts.Update.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.RunnerSettings.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.RunnerSettings.Get.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.RunnerSettings.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.RunnerSettings.Replace.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Secrets.List.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Secrets.Get.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Secrets.Replace.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Secrets.Delete.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups.Update.route)
            }
            Self.record("GitHubContracts5.Repos.Dependabot.Updates.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Updates.Create.route) }
            Self.record("GitHubContracts5.Repos.Dependabot.Updates.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Dependabot.Updates.Get.route) }
            Self.record("GitHubContracts5.Repos.DependencyGraph.Compare.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.DependencyGraph.Compare.List.route) }
            Self.record("GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport.Get.route) }
            Self.record("GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Get.route)
            }
            Self.record("GitHubContracts5.Repos.DependencyGraph.Sbom.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.DependencyGraph.Sbom.Get.route) }
            Self.record("GitHubContracts5.Repos.DependencyGraph.Snapshots.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.DependencyGraph.Snapshots.Create.route) }
            Self.record("GitHubContracts5.Repos.Deployments.Statuses.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Statuses.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts5.Repos.Deployments.Statuses.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Statuses.Create.route) }
            Self.record("GitHubContracts5.Repos.Deployments.Statuses.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Statuses.Get.route) }
            Self.record("GitHubContracts5.Repos.Deployments.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Deployments.List.route) }
            Self.record("GitHubContracts5.Repos.Deployments.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Create.route) }
            Self.record("GitHubContracts5.Repos.Deployments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Get.route) }
            Self.record("GitHubContracts5.Repos.Deployments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Deployments.Delete.route) }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.List.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Create.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Get.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Replace.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Delete.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.List.route", expected: 5) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.List.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentProtectionRules.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.List.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Create.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Get.route", expected: 5) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Get.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Delete.route)
            }
            Self.record("GitHubContracts5.Repos.Environments.Secrets.PublicKey.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts5.Repos.Environments.Secrets.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Secrets.List.route) }
            Self.record("GitHubContracts5.Repos.Environments.Secrets.Get.route", expected: 5) { Benchmark.consume(GitHubContracts5.Repos.Environments.Secrets.Get.route) }
            Self.record("GitHubContracts5.Repos.Environments.Secrets.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Secrets.Replace.route) }
            Self.record("GitHubContracts5.Repos.Environments.Secrets.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Secrets.Delete.route) }
            Self.record("GitHubContracts5.Repos.Environments.Variables.List.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Variables.List.route) }
            Self.record("GitHubContracts5.Repos.Environments.Variables.Create.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Variables.Create.route) }
            Self.record("GitHubContracts5.Repos.Environments.Variables.Get.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Variables.Get.route) }
            Self.record("GitHubContracts5.Repos.Environments.Variables.Update.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Variables.Update.route) }
            Self.record("GitHubContracts5.Repos.Environments.Variables.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts5.Repos.Environments.Variables.Delete.route) }
            Self.record("GitHubContracts5.Repos.Environments.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Environments.List.route) }
            Self.record("GitHubContracts5.Repos.Environments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Environments.Get.route) }
            Self.record("GitHubContracts5.Repos.Environments.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Environments.Replace.route) }
            Self.record("GitHubContracts5.Repos.Environments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Environments.Delete.route) }
            Self.record("GitHubContracts5.Repos.Events.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Events.List.route) }
            Self.record("GitHubContracts5.Repos.Forks.List.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Forks.List.route) }
            Self.record("GitHubContracts5.Repos.Forks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts5.Repos.Forks.Create.route) }
        }
    }
#endif
