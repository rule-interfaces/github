import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
import JSON

extension GitHub.API.Webhook.Deliver: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segment("webhook")
        HTTP.Content<HTTP.Router.Request, Swift.String.Coder>(Swift.String.Coder())
        HTTP.Header.Field<HTTP.Router.Request, GitHub.API.Webhook.Signature>(GitHub.API.Webhook.Signature.field)
        HTTP.Header.Field<HTTP.Router.Request, GitHub.API.Webhook.Event>(GitHub.API.Webhook.Event.field)
    }
}
