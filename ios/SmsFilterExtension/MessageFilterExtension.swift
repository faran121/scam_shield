import IdentityLookup

final class MessageFilterExtension: ILMessageFilterExtension {}

extension MessageFilterExtension: ILMessageFilterQueryHandling {
  func handle(
    _ queryRequest: ILMessageFilterQueryRequest,
    context: ILMessageFilterExtensionContext,
    completion: @escaping (ILMessageFilterQueryResponse) -> Void
  ) {
    let response = ILMessageFilterQueryResponse()

    // Phase 6 scaffold: iOS only allows classification of messages from
    // unknown senders. Production logic should call the shared backend
    // detection function with minimized content, then map to .junk only when
    // signals are strong. Defaulting to .none avoids false blocking.
    response.action = .none
    completion(response)
  }
}
