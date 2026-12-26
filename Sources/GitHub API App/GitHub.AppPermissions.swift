#if App
    internal import GitHub_API
    internal import JSON

    extension GitHub.AppPermissions {
        init(_ permissions: [GitHub.App.Permission]) throws(GitHub.App.Error) {
            let stated = JSON.object(permissions.map { ($0.name, .string($0.level)) })
            let kept: JSON
            do throws(JSON.Error) {
                self = try Self.coder.parse(stated.serialize())
                var written: [Swift.UInt8] = []
                try Self.coder.serialize(self, into: &written)
                kept = try JSON.parse(Swift.String(decoding: written, as: Swift.UTF8.self))
            } catch {
                throw .permission("a permission is not one GitHub knows: \(error)")
            }
            for permission in permissions where Swift.String(kept[permission.name]) != permission.level {
                throw .permission("GitHub knows no permission \(permission.name)=\(permission.level)")
            }
        }
    }
#endif
