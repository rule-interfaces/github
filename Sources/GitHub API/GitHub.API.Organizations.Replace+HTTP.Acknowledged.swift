public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.API.Organizations.Replace: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        GitHub.API.Organization.Part()
        "rulesets"
        \.ruleset
        HTTP.Body.json(GitHub.API.Ruleset.Draft.self)
    }
}
