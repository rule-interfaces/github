# github-api

Use this package when your code talks to the GitHub API and you want each capability as a value you can inject and replace in tests, without this package choosing HTTP, authentication or storage for you.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/github-api", branch: "main")`
- `.product(name: "GitHub API", package: "github-api")`
- `.product(name: "GitHub API App", package: "github-api")`, which needs `traits: ["App"]` on the `.package` line
- `.product(name: "GitHub API CLI", package: "github-api")`, which needs `traits: ["CLI"]` on the `.package` line
- `.product(name: "GitHub API HTTP Client", package: "github-api")`
- `.product(name: "GitHub API Git", package: "github-api")`, which needs `traits: ["Git"]` on the `.package` line
- `.product(name: "GitHub API Identity", package: "github-api")`, which needs `traits: ["Identity"]` on the `.package` line

## Products

- `GitHub API` (library)
- `GitHub API App` (library)
- `GitHub API CLI` (library)
- `GitHub API HTTP Client` (library)
- `GitHub API Git` (library)
- `GitHub API Identity` (library)

## Traits

- `App`
- `CLI`
- `Git`
- `HTTPClient`
- `Identity`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### GitHub_API

- `GitHub.API` (struct)
- `GitHub.API.Interface` (protocol)
- `GitHub.Branch` (enum)
- `GitHub.Branch.Compare` (struct)
- `GitHub.Branch.Compare.Part` (struct)
- `GitHub.Branch.Compare.Part.Buffer` (typealias)
- `GitHub.Branch.Compare.Part.Failure` (typealias)
- `GitHub.Branch.Compare.Part.Input` (typealias)
- `GitHub.Branch.Compare.Part.Output` (typealias)
- `GitHub.Branch.Comparison` (struct)
- `GitHub.Branch.Comparison.Coder` (struct)
- `GitHub.Branch.Head` (struct)
- `GitHub.Branch.Head.Coder` (struct)
- `GitHub.Branch.Name` (typealias)
- `GitHub.Branch.Page` (struct)
- `GitHub.Branch.Page.Part` (struct)
- `GitHub.Branch.Page.Part.Buffer` (typealias)
- `GitHub.Branch.Page.Part.Failure` (typealias)
- `GitHub.Branch.Page.Part.Input` (typealias)
- `GitHub.Branch.Page.Part.Output` (typealias)
- `GitHub.Branch.Part` (struct)
- `GitHub.Branch.Part.Buffer` (typealias)
- `GitHub.Branch.Part.Failure` (typealias)
- `GitHub.Branch.Part.Input` (typealias)
- `GitHub.Branch.Part.Output` (typealias)
- `GitHub.Branch.Summary` (struct)
- `GitHub.Branch.Summary.Coder` (struct)
- `GitHub.Branches` (struct)
- `GitHub.Branches.Interface` (protocol)
- `GitHub.Commit` (struct)
- `GitHub.Commit.Author` (struct)
- `GitHub.Commit.Author.Address` (typealias)
- `GitHub.Commit.Author.Coder` (struct)
- `GitHub.Commit.Authors` (struct)
- `GitHub.Commit.Authors.Answer` (struct)
- `GitHub.Commit.Authors.Answer.Coder` (struct)
- `GitHub.Commit.Authors.Coder` (struct)
- `GitHub.Commit.Authorship` (struct)
- `GitHub.Commit.Authorship.Coder` (struct)
- `GitHub.Commit.Coder` (struct)
- `GitHub.Commit.Page` (struct)
- `GitHub.Commit.Page.Part` (struct)
- `GitHub.Commit.Page.Part.Buffer` (typealias)
- `GitHub.Commit.Page.Part.Failure` (typealias)
- `GitHub.Commit.Page.Part.Input` (typealias)
- `GitHub.Commit.Page.Part.Output` (typealias)
- `GitHub.Commit.Part` (struct)
- `GitHub.Commit.Part.Buffer` (typealias)
- `GitHub.Commit.Part.Failure` (typealias)
- `GitHub.Commit.Part.Input` (typealias)
- `GitHub.Commit.Part.Output` (typealias)
- `GitHub.Commit.Range` (struct)
- `GitHub.Commit.Range.Part` (struct)
- `GitHub.Commit.Range.Part.Buffer` (typealias)
- `GitHub.Commit.Range.Part.Failure` (typealias)
- `GitHub.Commit.Range.Part.Input` (typealias)
- `GitHub.Commit.Range.Part.Output` (typealias)
- `GitHub.Commit.Reference` (typealias)
- `GitHub.Failure` (enum)
- `GitHub.Failure.Refusal` (struct)
- `GitHub.Failure.Refusal.Body` (typealias)
- `GitHub.Failure.Refusal.Buffer` (typealias)
- `GitHub.Failure.Refusal.Failure` (typealias)
- `GitHub.Failure.Refusal.Input` (typealias)
- `GitHub.Failure.Refusal.Output` (typealias)
- `GitHub.Installation` (struct)
- `GitHub.Installation.Coder` (struct)
- `GitHub.Installation.ID` (typealias)
- `GitHub.Installation.Part` (struct)
- `GitHub.Installation.Part.Buffer` (typealias)
- `GitHub.Installation.Part.Failure` (typealias)
- `GitHub.Installation.Part.Input` (typealias)
- `GitHub.Installation.Part.Output` (typealias)
- `GitHub.Installation.Permission` (struct)
- `GitHub.Installation.Permissions` (struct)
- `GitHub.Installation.Permissions.Coder` (struct)
- `GitHub.Installation.Repositories` (struct)
- `GitHub.Installation.Repositories.Part` (struct)
- `GitHub.Installation.Repositories.Part.Buffer` (typealias)
- `GitHub.Installation.Repositories.Part.Failure` (typealias)
- `GitHub.Installation.Repositories.Part.Input` (typealias)
- `GitHub.Installation.Repositories.Part.Output` (typealias)
- `GitHub.Installation.Token` (struct)
- `GitHub.Installation.Token.Coder` (struct)
- `GitHub.Installations` (struct)
- `GitHub.Installations.Interface` (protocol)
- `GitHub.Issue` (enum)
- `GitHub.Issue.Change` (struct)
- `GitHub.Issue.Change.Coder` (struct)
- `GitHub.Issue.Comments` (struct)
- `GitHub.Issue.Comments.Entry` (struct)
- `GitHub.Issue.Comments.Entry.Coder` (struct)
- `GitHub.Issue.Comments.Entry.ID` (typealias)
- `GitHub.Issue.Comments.Part` (struct)
- `GitHub.Issue.Comments.Part.Buffer` (typealias)
- `GitHub.Issue.Comments.Part.Failure` (typealias)
- `GitHub.Issue.Comments.Part.Input` (typealias)
- `GitHub.Issue.Comments.Part.Output` (typealias)
- `GitHub.Issue.Draft` (struct)
- `GitHub.Issue.Draft.Coder` (struct)
- `GitHub.Issue.Listing` (struct)
- `GitHub.Issue.Listing.Entry` (struct)
- `GitHub.Issue.Listing.Entry.Coder` (struct)
- `GitHub.Issue.Listing.Part` (struct)
- `GitHub.Issue.Listing.Part.Buffer` (typealias)
- `GitHub.Issue.Listing.Part.Failure` (typealias)
- `GitHub.Issue.Listing.Part.Input` (typealias)
- `GitHub.Issue.Listing.Part.Output` (typealias)
- `GitHub.Issue.Note` (struct)
- `GitHub.Issue.Note.Coder` (struct)
- `GitHub.Issue.Number` (typealias)
- `GitHub.Issue.State` (enum)
- `GitHub.Issue.Summary` (struct)
- `GitHub.Issue.Summary.Coder` (struct)
- `GitHub.Issues` (struct)
- `GitHub.Issues.Interface` (protocol)
- `GitHub.Items` (struct)
- `GitHub.Items.Coder` (struct)
- `GitHub.Language` (struct)
- `GitHub.Language.Coder` (struct)
- `GitHub.List` (struct)
- `GitHub.List.Reply` (struct)
- `GitHub.List.Reply.Body` (typealias)
- `GitHub.List.Reply.Buffer` (typealias)
- `GitHub.List.Reply.Failure` (typealias)
- `GitHub.List.Reply.Input` (typealias)
- `GitHub.List.Reply.Output` (typealias)
- `GitHub.Listed` (protocol)
- `GitHub.Message` (struct)
- `GitHub.Message.Coder` (struct)
- `GitHub.OAuth` (enum)
- `GitHub.OAuth.API` (struct)
- `GitHub.OAuth.API.Interface` (protocol)
- `GitHub.OAuth.Authorization` (struct)
- `GitHub.OAuth.Exchange` (struct)
- `GitHub.OAuth.Exchange.Coder` (struct)
- `GitHub.OAuth.Exchange.Error` (struct)
- `GitHub.OAuth.Exchange.Refusal` (struct)
- `GitHub.OAuth.Exchange.Refusal.Body` (typealias)
- `GitHub.OAuth.Exchange.Refusal.Buffer` (typealias)
- `GitHub.OAuth.Exchange.Refusal.Failure` (typealias)
- `GitHub.OAuth.Exchange.Refusal.Input` (typealias)
- `GitHub.OAuth.Exchange.Refusal.Output` (typealias)
- `GitHub.OAuth.Token` (struct)
- `GitHub.OAuth.Token.Coder` (struct)
- `GitHub.Organization` (enum)
- `GitHub.Organization.Name` (typealias)
- `GitHub.Organization.Part` (struct)
- `GitHub.Organization.Part.Buffer` (typealias)
- `GitHub.Organization.Part.Failure` (typealias)
- `GitHub.Organization.Part.Input` (typealias)
- `GitHub.Organization.Part.Output` (typealias)
- `GitHub.Organization.Repositories` (struct)
- `GitHub.Organization.Repositories.Part` (struct)
- `GitHub.Organization.Repositories.Part.Buffer` (typealias)
- `GitHub.Organization.Repositories.Part.Failure` (typealias)
- `GitHub.Organization.Repositories.Part.Input` (typealias)
- `GitHub.Organization.Repositories.Part.Output` (typealias)
- `GitHub.Organization.Selection` (enum)
- `GitHub.Organizations` (struct)
- `GitHub.Organizations.Interface` (protocol)
- `GitHub.Owner` (enum)
- `GitHub.Owner.ID` (typealias)
- `GitHub.Owner.Kind` (enum)
- `GitHub.Owner.Login` (typealias)
- `GitHub.Owner.Repositories` (struct)
- `GitHub.Owner.Repositories.Coder` (struct)
- `GitHub.Owner.Repositories.Entry` (struct)
- `GitHub.Owner.Repositories.Page` (struct)
- `GitHub.Owner.Repositories.Page.Coder` (struct)
- `GitHub.Owner.Summary` (struct)
- `GitHub.Owner.Summary.Coder` (struct)
- `GitHub.Owners` (struct)
- `GitHub.Owners.Interface` (protocol)
- `GitHub.Page` (enum)
- `GitHub.Page.Link` (struct)
- `GitHub.Page.Number` (struct)
- `GitHub.Page.Size` (struct)
- `GitHub.Paged` (protocol)
- `GitHub.Project` (enum)
- `GitHub.Project.Addition` (struct)
- `GitHub.Project.Addition.Coder` (struct)
- `GitHub.Project.Item` (struct)
- `GitHub.Project.Item.Coder` (struct)
- `GitHub.Project.Refusal` (struct)
- `GitHub.Project.Refusal.Body` (typealias)
- `GitHub.Project.Refusal.Buffer` (typealias)
- `GitHub.Project.Refusal.Failure` (typealias)
- `GitHub.Project.Refusal.Input` (typealias)
- `GitHub.Project.Refusal.Output` (typealias)
- `GitHub.Projects` (struct)
- `GitHub.Projects.Interface` (protocol)
- `GitHub.Queried` (protocol)
- `GitHub.Query` (struct)
- `GitHub.Query.Body` (typealias)
- `GitHub.Query.Buffer` (typealias)
- `GitHub.Query.Failure` (typealias)
- `GitHub.Query.Input` (typealias)
- `GitHub.Query.Output` (typealias)
- `GitHub.Repositories` (struct)
- `GitHub.Repositories.Interface` (protocol)
- `GitHub.Repository` (enum)
- `GitHub.Repository.Change` (struct)
- `GitHub.Repository.Change.Coder` (struct)
- `GitHub.Repository.Collaborator` (enum)
- `GitHub.Repository.Collaborator.Addition` (struct)
- `GitHub.Repository.Collaborator.Addition.Body` (typealias)
- `GitHub.Repository.Collaborator.Addition.Buffer` (typealias)
- `GitHub.Repository.Collaborator.Addition.Failure` (typealias)
- `GitHub.Repository.Collaborator.Addition.Input` (typealias)
- `GitHub.Repository.Collaborator.Addition.Output` (typealias)
- `GitHub.Repository.Collaborator.Grant` (struct)
- `GitHub.Repository.Collaborator.Grant.Coder` (struct)
- `GitHub.Repository.Collaborator.Invitation` (enum)
- `GitHub.Repository.Collaborator.Membership` (struct)
- `GitHub.Repository.Collaborator.Membership.Body` (typealias)
- `GitHub.Repository.Collaborator.Membership.Buffer` (typealias)
- `GitHub.Repository.Collaborator.Membership.Failure` (typealias)
- `GitHub.Repository.Collaborator.Membership.Input` (typealias)
- `GitHub.Repository.Collaborator.Membership.Output` (typealias)
- `GitHub.Repository.Collaborator.Permission` (enum)
- `GitHub.Repository.Entry` (enum)
- `GitHub.Repository.Entry.Coder` (struct)
- `GitHub.Repository.ID` (typealias)
- `GitHub.Repository.License` (struct)
- `GitHub.Repository.License.Coder` (struct)
- `GitHub.Repository.Metadata` (struct)
- `GitHub.Repository.Metadata.Coder` (struct)
- `GitHub.Repository.Name` (typealias)
- `GitHub.Repository.Path` (struct)
- `GitHub.Repository.Path.Part` (struct)
- `GitHub.Repository.Path.Part.Buffer` (typealias)
- `GitHub.Repository.Path.Part.Failure` (typealias)
- `GitHub.Repository.Path.Part.Input` (typealias)
- `GitHub.Repository.Path.Part.Output` (typealias)
- `GitHub.Repository.Reporting` (struct)
- `GitHub.Repository.Reporting.Coder` (struct)
- `GitHub.Repository.Runs` (struct)
- `GitHub.Repository.Runs.Part` (struct)
- `GitHub.Repository.Runs.Part.Buffer` (typealias)
- `GitHub.Repository.Runs.Part.Failure` (typealias)
- `GitHub.Repository.Runs.Part.Input` (typealias)
- `GitHub.Repository.Runs.Part.Output` (typealias)
- `GitHub.Repository.Security` (struct)
- `GitHub.Repository.Security.Attachment` (struct)
- `GitHub.Repository.Security.Attachment.Coder` (struct)
- `GitHub.Repository.Security.Attachment.Reply` (struct)
- `GitHub.Repository.Security.Attachment.Reply.Body` (typealias)
- `GitHub.Repository.Security.Attachment.Reply.Buffer` (typealias)
- `GitHub.Repository.Security.Attachment.Reply.Failure` (typealias)
- `GitHub.Repository.Security.Attachment.Reply.Input` (typealias)
- `GitHub.Repository.Security.Attachment.Reply.Output` (typealias)
- `GitHub.Repository.Security.Attachment.State` (struct)
- `GitHub.Repository.Security.Coder` (struct)
- `GitHub.Repository.Security.Configuration` (struct)
- `GitHub.Repository.Security.Configuration.Coder` (struct)
- `GitHub.Repository.Security.Setting` (enum)
- `GitHub.Repository.Slug` (struct)
- `GitHub.Repository.Slug.Part` (struct)
- `GitHub.Repository.Slug.Part.Buffer` (typealias)
- `GitHub.Repository.Slug.Part.Failure` (typealias)
- `GitHub.Repository.Slug.Part.Input` (typealias)
- `GitHub.Repository.Slug.Part.Output` (typealias)
- `GitHub.Repository.Sort` (enum)
- `GitHub.Repository.Stargazer` (struct)
- `GitHub.Repository.Stargazer.Coder` (struct)
- `GitHub.Repository.Stargazers` (struct)
- `GitHub.Repository.Stargazers.Part` (struct)
- `GitHub.Repository.Stargazers.Part.Buffer` (typealias)
- `GitHub.Repository.Stargazers.Part.Failure` (typealias)
- `GitHub.Repository.Stargazers.Part.Input` (typealias)
- `GitHub.Repository.Stargazers.Part.Output` (typealias)
- `GitHub.Repository.Summary` (struct)
- `GitHub.Repository.Summary.Coder` (struct)
- `GitHub.Repository.Visibility` (enum)
- `GitHub.Repository.Zipball` (enum)
- `GitHub.Repository.Zipball.Answer` (enum)
- `GitHub.Repository.Zipball.Answer.Reply` (struct)
- `GitHub.Repository.Zipball.Answer.Reply.Body` (typealias)
- `GitHub.Repository.Zipball.Answer.Reply.Buffer` (typealias)
- `GitHub.Repository.Zipball.Answer.Reply.Failure` (typealias)
- `GitHub.Repository.Zipball.Answer.Reply.Input` (typealias)
- `GitHub.Repository.Zipball.Answer.Reply.Output` (typealias)
- `GitHub.Ruleset` (struct)
- `GitHub.Ruleset.Bypass` (struct)
- `GitHub.Ruleset.Bypass.Coder` (struct)
- `GitHub.Ruleset.Coder` (struct)
- `GitHub.Ruleset.Detail` (struct)
- `GitHub.Ruleset.Detail.Coder` (struct)
- `GitHub.Ruleset.Draft` (struct)
- `GitHub.Ruleset.Draft.Coder` (struct)
- `GitHub.Ruleset.Rule` (struct)
- `GitHub.Ruleset.Rule.Coder` (struct)
- `GitHub.Traffic` (enum)
- `GitHub.Traffic.Clones` (struct)
- `GitHub.Traffic.Clones.Coder` (struct)
- `GitHub.Traffic.Interval` (enum)
- `GitHub.Traffic.Path` (struct)
- `GitHub.Traffic.Path.Coder` (struct)
- `GitHub.Traffic.Referrer` (struct)
- `GitHub.Traffic.Referrer.Coder` (struct)
- `GitHub.Traffic.Sample` (struct)
- `GitHub.Traffic.Sample.Coder` (struct)
- `GitHub.Traffic.Views` (struct)
- `GitHub.Traffic.Views.Coder` (struct)
- `GitHub.Traversal` (enum)
- `GitHub.Traversal.Duplicate` (enum)
- `GitHub.Traversal.Error` (enum)
- `GitHub.Traversal.Order` (struct)
- `GitHub.User` (enum)
- `GitHub.User.API` (struct)
- `GitHub.User.API.Interface` (protocol)
- `GitHub.User.Account` (struct)
- `GitHub.User.Account.Coder` (struct)
- `GitHub.User.Account.Kind` (enum)
- `GitHub.User.Account.Part` (struct)
- `GitHub.User.Account.Part.Buffer` (typealias)
- `GitHub.User.Account.Part.Failure` (typealias)
- `GitHub.User.Account.Part.Input` (typealias)
- `GitHub.User.Account.Part.Output` (typealias)
- `GitHub.User.Email` (struct)
- `GitHub.User.Email.Coder` (struct)
- `GitHub.User.ID` (typealias)
- `GitHub.User.Login` (typealias)
- `GitHub.User.Part` (struct)
- `GitHub.User.Part.Buffer` (typealias)
- `GitHub.User.Part.Failure` (typealias)
- `GitHub.User.Part.Input` (typealias)
- `GitHub.User.Part.Output` (typealias)
- `GitHub.User.Profile` (struct)
- `GitHub.User.Profile.Coder` (struct)
- `GitHub.User.Repositories` (struct)
- `GitHub.User.Repositories.Part` (struct)
- `GitHub.User.Repositories.Part.Buffer` (typealias)
- `GitHub.User.Repositories.Part.Failure` (typealias)
- `GitHub.User.Repositories.Part.Input` (typealias)
- `GitHub.User.Repositories.Part.Output` (typealias)
- `GitHub.User.Selection` (enum)
- `GitHub.User.Summary` (struct)
- `GitHub.User.Summary.Coder` (struct)
- `GitHub.Version` (struct)
- `GitHub.Webhook` (struct)
- `GitHub.Webhook.Event` (struct)
- `GitHub.Webhook.Failure` (enum)
- `GitHub.Webhook.Interface` (protocol)
- `GitHub.Webhook.Issue` (struct)
- `GitHub.Webhook.Push` (struct)
- `GitHub.Webhook.Run` (struct)
- `GitHub.Webhook.Signature` (struct)
- `GitHub.Workflow` (enum)
- `GitHub.Workflow.ID` (typealias)
- `GitHub.Workflow.Identifier` (enum)
- `GitHub.Workflow.Identifier.Part` (struct)
- `GitHub.Workflow.Identifier.Part.Buffer` (typealias)
- `GitHub.Workflow.Identifier.Part.Failure` (typealias)
- `GitHub.Workflow.Identifier.Part.Input` (typealias)
- `GitHub.Workflow.Identifier.Part.Output` (typealias)
- `GitHub.Workflow.Page` (struct)
- `GitHub.Workflow.Page.Part` (struct)
- `GitHub.Workflow.Page.Part.Buffer` (typealias)
- `GitHub.Workflow.Page.Part.Failure` (typealias)
- `GitHub.Workflow.Page.Part.Input` (typealias)
- `GitHub.Workflow.Page.Part.Output` (typealias)
- `GitHub.Workflow.Run` (enum)
- `GitHub.Workflow.Run.ID` (typealias)
- `GitHub.Workflow.Run.Job` (struct)
- `GitHub.Workflow.Run.Job.Coder` (struct)
- `GitHub.Workflow.Run.Job.Conclusion` (enum)
- `GitHub.Workflow.Run.Job.Log` (enum)
- `GitHub.Workflow.Run.Job.Log.Answer` (enum)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply` (struct)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply.Body` (typealias)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply.Buffer` (typealias)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply.Failure` (typealias)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply.Input` (typealias)
- `GitHub.Workflow.Run.Job.Log.Answer.Reply.Output` (typealias)
- `GitHub.Workflow.Run.Job.Log.Failure` (struct)
- `GitHub.Workflow.Run.Jobs` (struct)
- `GitHub.Workflow.Run.Jobs.Part` (struct)
- `GitHub.Workflow.Run.Jobs.Part.Buffer` (typealias)
- `GitHub.Workflow.Run.Jobs.Part.Failure` (typealias)
- `GitHub.Workflow.Run.Jobs.Part.Input` (typealias)
- `GitHub.Workflow.Run.Jobs.Part.Output` (typealias)
- `GitHub.Workflow.Run.Status` (enum)
- `GitHub.Workflow.Run.Summary` (struct)
- `GitHub.Workflow.Run.Summary.Coder` (struct)
- `GitHub.Workflow.Runs` (struct)
- `GitHub.Workflow.Runs.Part` (struct)
- `GitHub.Workflow.Runs.Part.Buffer` (typealias)
- `GitHub.Workflow.Runs.Part.Failure` (typealias)
- `GitHub.Workflow.Runs.Part.Input` (typealias)
- `GitHub.Workflow.Runs.Part.Output` (typealias)
- `GitHub.Workflow.Summary` (struct)
- `GitHub.Workflow.Summary.Coder` (struct)
- `GitHub.Workflow.Trigger` (struct)
- `GitHub.Workflow.Trigger.Coder` (struct)
- `GitHub.Workflows` (struct)
- `GitHub.Workflows.Interface` (protocol)

### GitHub_API_App

- `GitHub.App` (struct)
- `GitHub.App.Clock` (enum)
- `GitHub.App.Error` (enum)
- `GitHub.App.Key` (enum)
- `GitHub.App.Keychain` (enum)
- `GitHub.App.Token` (struct)
- `GitHub.App.Token.Coder` (struct)
- `GitHub.App.Tokens` (class)
- `GitHub.App.Variable` (enum)

### GitHub_API_CLI

- `GitHub.CLI` (struct)
- `GitHub.CLI.Chunks` (typealias)
- `GitHub.CLI.Error` (enum)
- `GitHub.CLI.Owners` (enum)

### GitHub_API_HTTP_Client

- `GitHub.Validators` (class)

### GitHub_API_Identity

- `GitHub.Workflow.Identity` (struct)
- `GitHub.Workflow.Identity.Failure` (enum)
- `GitHub.Workflow.Identity.Keys` (class)
- `GitHub.Workflow.Identity.Request` (struct)
- `GitHub.Workflow.Reference` (struct)

## Operations

### `GitHub.Branches`

- `list(_:)`: `GET /`
- `head(_:name:)`: `GET /`
- `compare(_:)`: `GET /`
- `delete(_:name:)`: `DELETE /`

### `GitHub.Installations`

- `organization(_:)`: `GET /`
- `user(_:)`: `GET /`
- `mint(installation:permissions:)`: `POST /`
- `repositories(_:)`: `GET /`

### `GitHub.Issues`

- `comment(_:number:_:)`: `POST /`
- `update(_:number:_:)`: `PATCH /`
- `read(_:number:)`: `GET /`
- `open(_:_:)`: `POST /`
- `comments(_:)`: `GET /`
- `list(_:)`: `GET /`

### `GitHub.OAuth.API`

- `exchange(_:)`: `POST /`

### `GitHub.Organizations`

- `repositories(_:)`: `GET /`
- `rulesets(_:)`: `GET /`
- `protect(_:_:)`: `POST /`
- `replace(_:ruleset:_:)`: `PUT /`

### `GitHub.Owners`

- `repositories(_:)`: `POST /`

### `GitHub.Projects`

- `add(_:)`: `POST /`

### `GitHub.Repositories`

- `metadata(_:)`: `GET /`
- `content(_:path:)`: `GET /`
- `stargazers(_:)`: `GET /`
- `views(_:per:)`: `GET /`
- `clones(_:per:)`: `GET /`
- `paths(_:)`: `GET /`
- `referrers(_:)`: `GET /`
- `commit(_:reference:)`: `GET /`
- `commits(_:)`: `GET /`
- `range(_:)`: `GET /`
- `authors(_:)`: `POST /`
- `rules(_:branch:)`: `GET /`
- `rulesets(_:parents:)`: `GET /`
- `ruleset(_:id:)`: `GET /`
- `protect(_:_:)`: `POST /`
- `replace(_:ruleset:_:)`: `PUT /`
- `reporting(_:)`: `GET /`
- `report(_:)`: `PUT /`
- `configuration(_:)`: `GET /`
- `update(_:_:)`: `PATCH /`
- `collaborator(_:login:)`: `GET /`
- `invite(_:login:_:)`: `PUT /`
- `remove(_:login:)`: `DELETE /`
- `zipball(_:ref:)`: `GET /`

### `GitHub.User.API`

- `profile()`: `GET /`
- `account(_:)`: `GET /`
- `emails()`: `GET /`
- `repositories(_:)`: `GET /`

### `GitHub.Webhook`

- `deliver(_:signature:event:)`: `POST /webhook`

### `GitHub.Workflows`

- `list(_:)`: `GET /`
- `dispatch(_:workflow:_:)`: `POST /`
- `jobs(_:)`: `GET /`
- `runs(_:)`: `GET /`
- `branch(_:)`: `GET /`
- `summary(_:run:)`: `GET /`
- `log(_:job:)`: `GET /`
