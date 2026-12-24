extension GitHub.API.Webhook.Deliver.Input {
    public var body: [UInt8] { Array(payload.utf8) }

    public func verify(secret: String) throws(GitHub.API.Webhook.Failure) {
        guard signature.verifies(body, secret: secret) else { throw .mismatch }
    }

    public func push(secret: String) throws(GitHub.API.Webhook.Failure) -> GitHub.API.Webhook.Push {
        try verify(secret: secret)
        guard event == .push, let push = GitHub.API.Webhook.Push(body) else { throw .unreadable }
        return push
    }

    public func run(secret: String) throws(GitHub.API.Webhook.Failure) -> GitHub.API.Webhook.Run {
        try verify(secret: secret)
        guard event == .run, let run = GitHub.API.Webhook.Run(body) else { throw .unreadable }
        return run
    }

    public func issue(secret: String) throws(GitHub.API.Webhook.Failure) -> GitHub.API.Webhook.Issue {
        try verify(secret: secret)
        guard event == .issues, let issue = GitHub.API.Webhook.Issue(body) else { throw .unreadable }
        return issue
    }

    public func repository(secret: String) throws(GitHub.API.Webhook.Failure) -> GitHub.API.Webhook.Repository {
        try verify(secret: secret)
        guard event == .repository, let repository = GitHub.API.Webhook.Repository(body) else { throw .unreadable }
        return repository
    }
}
