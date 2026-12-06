# LogRocket (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [LogRocket](https://logrocket.com/) session replay. It
replaces Custom HTML snippets:

- **Initialization** – loads LogRocket with optional consent check, privacy, console and network options
- **Events to dataLayer** – session URL of every LogRocket session
- **Actions** – identify, track, capture error messages and start new session via the
  [LogRocket JavaScript SDK](https://docs.logrocket.com/reference/init)

This template is not affiliated with or supported by LogRocket.

![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-submitted-orange) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/logrocket-tag) ![License](https://img.shields.io/github/license/mbaersch/logrocket-tag)

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize LogRocket*, enter app ID and script URL from your setup snippet
   (*Settings → Project Setup*) and fire it on *Initialization – All Pages*. LogRocket recommends calling
   `init` as early as possible. Remove any Custom HTML tag that loads LogRocket.
3. Create **action tags** as needed, e.g. identify after login.

Init and actions can be combined in one tag. Firing an init tag again is safe: LogRocket is loaded and
initialized only once per page.

## Initialization

| Field | LogRocket option |
|---|---|
| App ID | first argument of `LogRocket.init()` |
| Script URL | `src` of setup snippet, default `https://cdn.logr-in.com/LogRocket.min.js` |
| Release | `release` |
| Root hostname | `rootHostname` – one session across subdomains |
| Capture IP address | `shouldCaptureIP` |
| Keep user identity across subdomains | `persistUserIdInfo` |
| Cross-site iframe cookies | `cookiePolicy: 'crossSite'` |
| SDK messages in browser console | `shouldDebugLog` |
| Input fields | `dom.inputSanitizer` (`true` or `'lipsum'`) |
| Redact all text / images, page titles | `dom.textSanitizer`, `dom.imageSanitizer`, `dom.disablePageTitles` |
| Redact / hide selectors, hidden attributes | `dom.redactSelectors`, `dom.hideSelectors`, `dom.hiddenAttributes` (comma separated) |
| Remove URL parameters | `browser.urlSanitizer` – removes listed query parameters from recorded URLs |
| Record console logs, console errors as issues | `console.isEnabled`, `console.shouldAggregateConsoleErrors` |
| Record network requests | `network.isEnabled` |
| Requests / responses without body or headers, ignored URLs | `network.requestSanitizer`, `network.responseSanitizer` |
| Merge iframes | `mergeIframes`, `parentDomain`, `childDomains` |
| Server URL, logger script URL | `serverURL`, `window._lrAsyncScript` – own proxy |

Sanitizers are built by the template from these fields; custom sanitizer code is not possible in a sandboxed
template.

Defaults are stricter than LogRocket's own: all input fields are redacted, and network requests and
responses are recorded without bodies and headers, which often contain form data, tokens or session IDs.
Console logs are recorded by default, including everything other scripts write to the console.

### Script URL

LogRocket's setup snippet loads `LogRocket.min.js` from one of several CDN hosts. All hosts known to the
LogRocket script are allowed in the template's permissions:

`cdn.logr-in.com`, `cdn.logrocket.com`, `cdn.logrocket.io`, `cdn.lr-ingest.io`, `cdn.lr-in.com`,
`cdn.lr-in-prod.com`, `cdn.lr-ingest.com`, `cdn.ingest-lr.com`, `cdn.lr-intake.com`, `cdn.intake-lr.com`,
`cdn.logr-ingest.com`, `cdn.lrkt-in.com`, `cdn.lgrckt-in.com`

LogRocket derives its data endpoint from the script's host, so use the URL from your snippet. To load the
script through your own proxy, enter its URL **and** add it to permission *Injects scripts* of the template
(*Templates → LogRocket (unofficial) → Permissions*); without that entry the tag fails. Proxy URLs for data
(*Server URL*) and logger script (*Logger script URL*) need no permission, as LogRocket uses them itself.

### Consent

LogRocket has no consent API and sets cookies `_lr_tabs_` and `_lr_hb_`. The template therefore loads
LogRocket **only with consent**:

| Consent check | Behavior |
|---|---|
| None | LogRocket is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads selected consent type (default `analytics_storage`). If consent is granted later on same page, a consent listener loads LogRocket. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

If consent is revoked, the template calls `LogRocket.uninstall()`, which stops recording. This method is
part of LogRocket's script but not documented. Actions of this template that fire while consent is revoked
are dropped. If consent is revoked while the script is still loading, LogRocket is not initialized at all.
`LogRocket.init()` only works once per page, so if consent is granted again on the same page, recording
resumes with the next page load. Can be switched off.

## Events to dataLayer

When enabled, the template registers `LogRocket.getSessionURL()`. LogRocket calls it once recording has
started and again for every new session (e.g. after 30 minutes of inactivity):

```js
{event: 'logrocket_session', logrocket_session_url: 'https://app.logrocket.com/...'}
```

The event name can be changed. Use it e.g. to send the session URL to analytics or support tools.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | LogRocket API |
|---|---|---|
| 1 | Start new session | `LogRocket.startNewSession()` – rarely needed, uses up session quota |
| 2 | Identify user | `LogRocket.identify(uid, {name, email, ...traits})` – max. 10 calls per page |
| 3 | Track event | `LogRocket.track(name, {...properties, revenue})` |
| 4 | Capture error message | `LogRocket.captureMessage(message, {tags, extra})` |

Property and trait values from variables keep their type; LogRocket accepts strings, numbers, booleans and
arrays of these. Property names must be shorter than 100 characters. *Revenue* accepts `42.99`, `42,99`,
`1.234,56` or `1,234.56`; with both separators the last one is the decimal separator.

LogRocket methods only work after the script has loaded. While the script is loading, the template buffers
actions and passes them on after `LogRocket.init()`, so actions in the init tag itself or in tags firing
shortly after it need no tag sequencing. Actions without consent or before the init tag has fired are
dropped, not replayed after a later consent: if an action tag can fire before the init tag, use tag
sequencing (init tag as setup tag). If LogRocket was loaded in another way, the template
detects it and calls the methods directly; consent handling and session events then do not apply.

### Forwarding dataLayer events

LogRocket's GTM guide suggests overwriting `dataLayer.push` to forward every event. With this template, use
a *Track event* action with event name `{{Event}}` on a *Custom Event* trigger (e.g. regex `.*`, excluding
`gtm.*` events) and add the dataLayer variables you need as properties.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[LogRocket tag]`. Invalid
input (e.g. identify without user ID, revenue that is not a number) makes the tag report *Failed* in Tag
Assistant.

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://<cdn host>/LogRocket.min.js` for all CDN hosts listed above |
| Accesses global variables | `dataLayer` (read/write/execute), `_lrAsyncScript` (write), `LogRocket.identify` (read/execute), `LogRocket.init`, `.track`, `.captureMessage`, `.startNewSession`, `.getSessionURL`, `.uninstall` (execute) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading state, consent state and buffered calls per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
