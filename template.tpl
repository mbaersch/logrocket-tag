___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "LogRocket (unofficial)",
  "categories": [
    "SESSION_RECORDING",
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAAB1Sbt7TcVnTbN1Sbt7Prx1Sbt8a+gAAP//AP+BUM5/AH+oVvp/f3+qVap6TMMmHkD/AAAAEHRSTlMA/PsWoAVjCAEB/wIDAgOlwREr9gAAAvdJREFUeNqllc9LFGEYx7/vzM6upq0zm9GWuc3WdjCyRqNLWG1KBUKwEIKn2PoHSgg6RVsdO7RdpC5RkkGEtdEhlTI7RBGGKxp4sJw1oU3NfXeDdhacmQ669s7OjJfe0/vjw/f5vs8887w8rONmLouNRg2QtO4Q61KJLH0oWXZ462qhaGzt/uiuoHC5vDRvkeDYxeZJSk2jJeUa4o4nq6EUmp1yUxjKU8A8P+Dmwa81UAAkhLRziF55WgNACsF5Z2CuoAIAAmrJEeAXTA0AoMnBrJNJz7PyTHS+xdALujoxv086AuJ6gojH6Zo8QhSkjpgU2BVN2hU4AiDQXp8HiKg6lEKiJSwF4oA3LAV2OnmItlDUD/iU4TBMH++QB/ozS4p7IkukSLXavGFXeJUGmifif369BIwqe4iaFROo1hOamgL0joQN0HgRKAqJoBwDqEptAAcAk58erjQ1UxBFtXswAFNS3m+6IsGxJn0AsNxRSl+eBfAvUetZLxIA5rdTofumRWEd8OgAkJ+ZqaPOgKADgJlbW6ZsHiK68x9X/tyCcXycOd+yv6xRJkcmfmgMoBXGDAvA93ut3qrOIMsCB0+PW6tDW542GZO+s28r62fx8CUGEK7bCoxUxZhbJPIpWgnwi4wCHa08h2n42ERFXdvaKhAddTjyMkAsKtpMcr8Zk4LZaDN5gKYZD5w9giwzJ5xO7USSAYiHAIAkAgAhAGCKaQbQmhQAJFICQG7vFgGIyRgbXJYB1A/vlSRJvDB2QgR4v8WdCkA60vbO3x7J6IceEYArWmoyngEh/TcanqSBY62NcybVDWsJevr6lBjg6+pSAIHv3LftrkVBuPW5t7p7vpY+BX9x6mjqdaknaGvFqQc7Bgutoa8ZonqL9l/vXHcMWs4/M5LJAUWhLenQzGOB52utWHd5DtzrAUwTJhsBYh4IEFdAHudkkHyMet3i8YonHIjzimuIq1+u0brtZ6bdH+bkaOdjoSa5waXe9JwcxP+Ne+mKjb/4cexmMqeQ7wAAAABJRU5ErkJggg=="
  },
  "description": "Unofficial LogRocket tag: loads LogRocket with optional consent check and privacy options, pushes session URL to dataLayer. Uses LogRocket API (identify, track, captureMessage).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize LogRocket (load script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, as early as possible, e.g. on 'Initialization - All Pages'. Firing it again is safe: script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "appId",
        "displayName": "App ID",
        "simpleValueType": true,
        "valueHint": "e.g. abc123/my-app",
        "help": "Settings > Project Setup.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "scriptUrl",
        "displayName": "Script URL",
        "simpleValueType": true,
        "valueHint": "https://cdn.logr-in.com/LogRocket.min.js",
        "help": "Copy src from setup snippet (Settings > Project Setup). Empty: cdn.logr-in.com. All LogRocket CDN hosts are allowed; any other URL (e.g. own proxy) requires adding it to permission 'Injects scripts' of this template, otherwise tag fails."
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM's built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no script is loaded."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on same page, LogRocket is loaded via consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{LogRocket Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP's consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "stopOnRevoke",
            "checkboxText": "Stop recording when consent is revoked (LogRocket.uninstall)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "If consent is granted again on same page, recording resumes with next page load.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "none",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "generalGroup",
        "displayName": "General",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "TEXT",
            "name": "release",
            "displayName": "Release",
            "simpleValueType": true,
            "valueHint": "e.g. 1.4.2",
            "help": "release"
          },
          {
            "type": "TEXT",
            "name": "rootHostname",
            "displayName": "Root hostname",
            "simpleValueType": true,
            "valueHint": ".example.com",
            "help": "rootHostname: one session across subdomains. Leading period required.",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\s*(\\..+)?\\s*$"
                ],
                "errorMessage": "Must start with a period."
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "shouldCaptureIP",
            "checkboxText": "Capture IP address",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "shouldCaptureIP"
          },
          {
            "type": "CHECKBOX",
            "name": "persistUserIdInfo",
            "checkboxText": "Keep user identity across subdomains",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "persistUserIdInfo: stores identity in cookie _lr_tabs_."
          },
          {
            "type": "CHECKBOX",
            "name": "cookieCrossSite",
            "checkboxText": "Cross-site iframe cookies",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "cookiePolicy: 'crossSite'"
          },
          {
            "type": "CHECKBOX",
            "name": "shouldDebugLog",
            "checkboxText": "SDK messages in browser console",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "shouldDebugLog"
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "privacyGroup",
        "displayName": "Privacy (DOM)",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "inputSanitizer",
            "displayName": "Input fields",
            "radioItems": [
              {
                "value": "false",
                "displayValue": "Record (password fields never)"
              },
              {
                "value": "true",
                "displayValue": "Redact all inputs"
              },
              {
                "value": "lipsum",
                "displayValue": "Replace input with Lorem Ipsum"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "true",
            "help": "dom.inputSanitizer. Elements with data-public are still recorded."
          },
          {
            "type": "CHECKBOX",
            "name": "textSanitizer",
            "checkboxText": "Redact all text",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "dom.textSanitizer"
          },
          {
            "type": "CHECKBOX",
            "name": "imageSanitizer",
            "checkboxText": "Redact all images",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "dom.imageSanitizer"
          },
          {
            "type": "CHECKBOX",
            "name": "disablePageTitles",
            "checkboxText": "Do not record page titles",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "dom.disablePageTitles"
          },
          {
            "type": "TEXT",
            "name": "redactSelectors",
            "displayName": "Redact selectors",
            "simpleValueType": true,
            "valueHint": ".private, #account",
            "help": "dom.redactSelectors, comma separated."
          },
          {
            "type": "TEXT",
            "name": "hideSelectors",
            "displayName": "Hide selectors",
            "simpleValueType": true,
            "valueHint": ".banner",
            "help": "dom.hideSelectors, comma separated: removed from replay entirely."
          },
          {
            "type": "TEXT",
            "name": "hiddenAttributes",
            "displayName": "Hidden attributes",
            "simpleValueType": true,
            "valueHint": "data-user",
            "help": "dom.hiddenAttributes, comma separated."
          },
          {
            "type": "TEXT",
            "name": "urlParamsToRemove",
            "displayName": "Remove URL parameters",
            "simpleValueType": true,
            "valueHint": "token, email",
            "help": "browser.urlSanitizer: query parameters removed from recorded URLs, comma separated."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "networkGroup",
        "displayName": "Console and network",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "consoleEnabled",
            "checkboxText": "Record console logs",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "console.isEnabled. Everything written to browser console is recorded, including data logged by other scripts."
          },
          {
            "type": "CHECKBOX",
            "name": "aggregateConsoleErrors",
            "checkboxText": "Show console errors as issues",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "console.shouldAggregateConsoleErrors",
            "enablingConditions": [
              {
                "paramName": "consoleEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "networkEnabled",
            "checkboxText": "Record network requests",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "network.isEnabled"
          },
          {
            "type": "SELECT",
            "name": "networkRequestMode",
            "displayName": "Requests",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "full",
                "displayValue": "Record everything"
              },
              {
                "value": "noBody",
                "displayValue": "Without body"
              },
              {
                "value": "noBodyHeaders",
                "displayValue": "Without body and headers"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "noBodyHeaders",
            "help": "network.requestSanitizer. Bodies and headers may contain form data, tokens or session IDs.",
            "enablingConditions": [
              {
                "paramName": "networkEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "SELECT",
            "name": "networkResponseMode",
            "displayName": "Responses",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "full",
                "displayValue": "Record everything"
              },
              {
                "value": "noBody",
                "displayValue": "Without body"
              },
              {
                "value": "noBodyHeaders",
                "displayValue": "Without body and headers"
              },
              {
                "value": "timingOnly",
                "displayValue": "Timing only"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "noBodyHeaders",
            "help": "network.responseSanitizer",
            "enablingConditions": [
              {
                "paramName": "networkEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "networkIgnoreUrls",
            "displayName": "Ignore requests to",
            "simpleValueType": true,
            "valueHint": "/api/auth, analytics.example.com",
            "help": "Requests whose URL contains one of these strings are not recorded, comma separated.",
            "enablingConditions": [
              {
                "paramName": "networkEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "iframeGroup",
        "displayName": "iframes",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "mergeIframes",
            "checkboxText": "Merge iframes into session",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "mergeIframes: needs LogRocket with same app ID inside iframe as well."
          },
          {
            "type": "TEXT",
            "name": "parentDomain",
            "displayName": "Parent domain",
            "simpleValueType": true,
            "valueHint": "https://www.example.com",
            "help": "parentDomain: only when this page runs inside a cross-origin iframe.",
            "enablingConditions": [
              {
                "paramName": "mergeIframes",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "childDomains",
            "displayName": "Child domains",
            "simpleValueType": true,
            "valueHint": "https://frame.example.com",
            "help": "childDomains, comma separated: origins of all iframes to merge.",
            "enablingConditions": [
              {
                "paramName": "mergeIframes",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "proxyGroup",
        "displayName": "Proxy",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "serverURL",
            "displayName": "Server URL",
            "simpleValueType": true,
            "valueHint": "https://logrocket-data.example.com/i",
            "help": "serverURL: own proxy for data ingestion."
          },
          {
            "type": "TEXT",
            "name": "asyncScriptUrl",
            "displayName": "Logger script URL",
            "simpleValueType": true,
            "valueHint": "https://logrocket-cdn.example.com/logger.min.js",
            "help": "window._lrAsyncScript: own proxy for logger script. Loaded by LogRocket, no permission needed."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventsGroup",
        "displayName": "Events to dataLayer",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "sessionEventEnabled",
            "checkboxText": "Push session URL to dataLayer",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "LogRocket.getSessionURL: fires once LogRocket has started and again for every new session (e.g. after 30 minutes of inactivity)."
          },
          {
            "type": "TEXT",
            "name": "sessionEventName",
            "displayName": "Event name",
            "simpleValueType": true,
            "valueHint": "logrocket_session",
            "help": "Pushes {event: <name>, logrocket_session_url: <url>}.",
            "enablingConditions": [
              {
                "paramName": "sessionEventEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "defaultValue": "logrocket_session"
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "startNewSessionEnabled",
        "checkboxText": "Start new session",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "LogRocket.startNewSession: rarely needed, e.g. for shared devices. Uses up session quota."
      },
      {
        "type": "CHECKBOX",
        "name": "identifyEnabled",
        "checkboxText": "Identify user",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "LogRocket.identify. Name and email are sent to LogRocket, not to dataLayer. Max. 10 calls per page."
      },
      {
        "type": "TEXT",
        "name": "identifyUid",
        "displayName": "User ID",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "help": "Immutable ID preferred.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyName",
        "displayName": "Name",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyEmail",
        "displayName": "Email",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "identifyTraits",
        "displayName": "Traits",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add trait",
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "trackEnabled",
        "checkboxText": "Track event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "LogRocket.track"
      },
      {
        "type": "TEXT",
        "name": "trackName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. Registered or {{Event}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "trackRevenue",
        "displayName": "Revenue",
        "simpleValueType": true,
        "valueHint": "{{Order Value}}",
        "help": "Special property revenue for funnels, e.g. 42.99, 42,99 or 1.234,56.",
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "trackProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "captureMessageEnabled",
        "checkboxText": "Capture error message",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "LogRocket.captureMessage: shown as issue."
      },
      {
        "type": "TEXT",
        "name": "message",
        "displayName": "Message",
        "simpleValueType": true,
        "valueHint": "e.g. Checkout failed",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "captureMessageEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "messageTags",
        "displayName": "Tags",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add tag",
        "enablingConditions": [
          {
            "paramName": "captureMessageEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "messageExtra",
        "displayName": "Extra data",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add data",
        "enablingConditions": [
          {
            "paramName": "captureMessageEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: start new session, identify, track, capture message. They are buffered while LogRocket is loading. Without consent or before the init tag has fired they are dropped: use tag sequencing if an action tag can fire before the init tag."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const dataLayerPush = createQueue('dataLayer');

const LOG_PREFIX = '[LogRocket tag]';
const DEFAULT_SCRIPT_URL = 'https://cdn.logr-in.com/LogRocket.min.js';
const MAX_PROPERTY_NAME = 99;

// templateStorage is shared by all tags of this template on a page. It keeps
// loading state, consent state and buffered calls across tag executions.
const KEY_REQUESTED = 'scriptRequested';
const KEY_LOADED = 'loaded';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';
const KEY_PENDING = 'pendingCalls';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function isTruthyConsent(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

// Values from variables keep their type; LogRocket accepts strings, numbers,
// booleans and arrays of these.
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    if (key.length > MAX_PROPERTY_NAME) {
      fail('property "' + key + '" skipped: name must be shorter than 100 characters');
      return;
    }
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function count(text, char) {
  return text.split(char).length - 1;
}

// Accepts 42.42, 42,42, 1.234,56 or 1,234.56. With both separators the last
// one is decimal; a separator occurring more than once is a thousands separator.
function parseAmount(value) {
  if (getType(value) === 'number') return value;
  let s = str(value).trim().split(' ').join('');
  if (s === '') return undefined;
  const lastDot = s.lastIndexOf('.');
  const lastComma = s.lastIndexOf(',');
  if (lastDot >= 0 && lastComma >= 0) {
    const decimal = lastDot > lastComma ? '.' : ',';
    const thousands = decimal === '.' ? ',' : '.';
    s = s.split(thousands).join('').split(decimal).join('.');
  } else if (lastComma >= 0) {
    s = count(s, ',') > 1 ? s.split(',').join('') : s.split(',').join('.');
  } else if (count(s, '.') > 1) {
    s = s.split('.').join('');
  }
  const n = makeNumber(s);
  return n === n ? n : undefined;
}

// Comma separated text to trimmed list without empty entries.
function splitList(value) {
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

/* ---------- LogRocket calls ---------- */

function isReady() {
  if (templateStorage.getItem(KEY_STOPPED)) return false;
  if (templateStorage.getItem(KEY_LOADED)) return true;
  // Detects LogRocket loaded outside of this template.
  return !templateStorage.getItem(KEY_REQUESTED) &&
    getType(copyFromWindow('LogRocket.identify')) === 'function';
}

// Methods depend on "this": they are called by path, not as copied functions.
function invokeLR(method, args) {
  const path = 'LogRocket.' + method;
  const a = args || [];
  if (a.length === 0) {
    callInWindow(path);
  } else if (a.length === 1) {
    callInWindow(path, a[0]);
  } else {
    callInWindow(path, a[0], a[1]);
  }
}

function callLR(method, args) {
  const a = args || [];
  if (templateStorage.getItem(KEY_STOPPED)) {
    log('LogRocket.' + method + '() dropped: consent revoked', a);
    return;
  }
  if (isReady()) {
    invokeLR(method, a);
    log('LogRocket.' + method + '() called', a);
    return;
  }
  // Only buffer while an init is loading; earlier calls would be replayed after a later consent.
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    log('LogRocket.' + method + '() dropped: LogRocket not initialized (no consent or init tag not fired yet)', a);
    return;
  }
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  pending.push({ method: method, args: a });
  templateStorage.setItem(KEY_PENDING, pending);
  log('LogRocket.' + method + '() buffered until LogRocket is loaded', a);
}

function drainPendingCalls() {
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  if (pending.length === 0 || !isReady()) return;
  templateStorage.setItem(KEY_PENDING, []);
  pending.forEach(function (call) {
    invokeLR(call.method, call.args);
    log('buffered LogRocket.' + call.method + '() called', call.args);
  });
}

/* ---------- sanitizers ---------- */

// Removes listed query parameters (case-insensitive) from a URL.
function removeQueryParams(url, names) {
  const hashPos = url.indexOf('#');
  const hash = hashPos >= 0 ? url.substring(hashPos) : '';
  const rest = hashPos >= 0 ? url.substring(0, hashPos) : url;
  const qPos = rest.indexOf('?');
  if (qPos < 0) return url;
  const kept = rest.substring(qPos + 1).split('&').filter(function (pair) {
    const name = pair.split('=')[0].toLowerCase();
    return pair !== '' && names.indexOf(name) < 0;
  });
  return rest.substring(0, qPos) + (kept.length > 0 ? '?' + kept.join('&') : '') + hash;
}

function copyObject(source) {
  const result = {};
  Object.keys(source).forEach(function (key) {
    result[key] = source[key];
  });
  return result;
}

function urlSanitizer() {
  const names = splitList(data.urlParamsToRemove).map(function (s) { return s.toLowerCase(); });
  return function (url) {
    return removeQueryParams(str(url), names);
  };
}

function requestSanitizer() {
  const ignored = splitList(data.networkIgnoreUrls);
  const mode = data.networkRequestMode;
  return function (request) {
    if (getType(request) !== 'object') return request;
    const url = str(request.url);
    for (let i = 0; i < ignored.length; i++) {
      if (url.indexOf(ignored[i]) >= 0) return null;
    }
    if (mode !== 'noBody' && mode !== 'noBodyHeaders') return request;
    const result = copyObject(request);
    result.body = null;
    if (mode === 'noBodyHeaders') result.headers = {};
    return result;
  };
}

function responseSanitizer() {
  const mode = data.networkResponseMode;
  return function (response) {
    if (mode === 'timingOnly') return null;
    if (getType(response) !== 'object') return response;
    const result = copyObject(response);
    result.body = undefined;
    if (mode === 'noBodyHeaders') result.headers = {};
    return result;
  };
}

/* ---------- initialization ---------- */

function buildOptions() {
  const options = {};
  if (isSet(data.release)) options.release = str(data.release).trim();
  if (isSet(data.rootHostname)) options.rootHostname = str(data.rootHostname).trim();
  if (data.shouldCaptureIP === false) options.shouldCaptureIP = false;
  if (data.shouldDebugLog === false) options.shouldDebugLog = false;
  if (data.persistUserIdInfo) options.persistUserIdInfo = true;
  if (data.cookieCrossSite) options.cookiePolicy = 'crossSite';
  if (isSet(data.serverURL)) options.serverURL = str(data.serverURL).trim();

  const consoleOptions = {};
  if (data.consoleEnabled === false) consoleOptions.isEnabled = false;
  if (data.aggregateConsoleErrors) consoleOptions.shouldAggregateConsoleErrors = true;
  if (Object.keys(consoleOptions).length > 0) options.console = consoleOptions;

  const dom = {};
  if (data.inputSanitizer === 'true') dom.inputSanitizer = true;
  if (data.inputSanitizer === 'lipsum') dom.inputSanitizer = 'lipsum';
  if (data.textSanitizer) dom.textSanitizer = true;
  if (data.imageSanitizer) dom.imageSanitizer = true;
  if (data.disablePageTitles) dom.disablePageTitles = true;
  if (isSet(data.redactSelectors)) dom.redactSelectors = splitList(data.redactSelectors);
  if (isSet(data.hideSelectors)) dom.hideSelectors = splitList(data.hideSelectors);
  if (isSet(data.hiddenAttributes)) dom.hiddenAttributes = splitList(data.hiddenAttributes);
  if (Object.keys(dom).length > 0) options.dom = dom;

  if (data.networkEnabled === false) {
    options.network = { isEnabled: false };
  } else {
    const network = {};
    if (isSet(data.networkIgnoreUrls) || data.networkRequestMode === 'noBody' ||
        data.networkRequestMode === 'noBodyHeaders') {
      network.requestSanitizer = requestSanitizer();
    }
    if (data.networkResponseMode === 'noBody' || data.networkResponseMode === 'noBodyHeaders' ||
        data.networkResponseMode === 'timingOnly') {
      network.responseSanitizer = responseSanitizer();
    }
    if (Object.keys(network).length > 0) options.network = network;
  }

  if (isSet(data.urlParamsToRemove)) options.browser = { urlSanitizer: urlSanitizer() };

  if (data.mergeIframes) {
    options.mergeIframes = true;
    if (isSet(data.parentDomain)) options.parentDomain = str(data.parentDomain).trim();
    if (isSet(data.childDomains)) options.childDomains = splitList(data.childDomains);
  }
  return options;
}

function scriptUrl() {
  return isSet(data.scriptUrl) ? str(data.scriptUrl).trim() : DEFAULT_SCRIPT_URL;
}

// getSessionURL() calls back on load and again for every new session.
function registerSessionUrl() {
  if (!data.sessionEventEnabled) return;
  const eventName = isSet(data.sessionEventName) ? str(data.sessionEventName).trim() : 'logrocket_session';
  invokeLR('getSessionURL', [function (url) {
    if (templateStorage.getItem(KEY_STOPPED)) return;
    const ev = { event: eventName, logrocket_session_url: str(url) };
    dataLayerPush(ev);
    log('dataLayer push', ev);
  }]);
}

function onScriptLoaded() {
  if (templateStorage.getItem(KEY_LOADED)) {
    drainPendingCalls();
    return;
  }
  if (templateStorage.getItem(KEY_STOPPED)) {
    log('consent revoked while loading: LogRocket not initialized');
    return;
  }
  const options = buildOptions();
  invokeLR('init', [str(data.appId).trim(), options]);
  templateStorage.setItem(KEY_LOADED, true);
  log('LogRocket.init() called', options);
  registerSessionUrl();
  drainPendingCalls();
}

function load(done) {
  if (!templateStorage.getItem(KEY_REQUESTED) && getType(copyFromWindow('LogRocket.identify')) === 'function') {
    log('LogRocket was already loaded by other code: init skipped');
    drainPendingCalls();
    done(true);
    return;
  }
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    templateStorage.setItem(KEY_REQUESTED, true);
    if (isSet(data.asyncScriptUrl)) setInWindow('_lrAsyncScript', str(data.asyncScriptUrl).trim(), true);
  }
  const url = scriptUrl();
  // Cache token: script is only injected once per page.
  injectScript(url, function () {
    log('script loaded', url);
    onScriptLoaded();
    done(true);
  }, function () {
    log('ERROR: script could not be loaded', url);
    done(false);
  }, url);
}

function revokeConsent() {
  if (!data.stopOnRevoke || templateStorage.getItem(KEY_STOPPED)) return;
  if (!templateStorage.getItem(KEY_REQUESTED)) return;
  templateStorage.setItem(KEY_STOPPED, true);
  templateStorage.setItem(KEY_PENDING, []);
  if (templateStorage.getItem(KEY_LOADED)) {
    invokeLR('uninstall');
    log('consent revoked: LogRocket.uninstall() called');
  } else {
    log('consent revoked while loading: LogRocket will not be initialized');
  }
}

function grantConsent(done) {
  if (templateStorage.getItem(KEY_STOPPED)) {
    // LogRocket.init() only works once per page.
    log('consent granted again: recording resumes with next page load');
    if (done) done(true);
    return;
  }
  load(done || function () {});
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthyConsent(data.manualConsent);
  return true;
}

function startInit(done) {
  if (!isSet(data.appId)) {
    fail('app ID is missing');
    done(false);
    return;
  }
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        grantConsent();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    grantConsent(done);
  } else {
    log('no consent: LogRocket not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

function runActions() {
  if (data.startNewSessionEnabled) callLR('startNewSession');

  if (data.identifyEnabled) {
    if (isSet(data.identifyUid)) {
      const traits = tableToObject(data.identifyTraits);
      if (isSet(data.identifyName)) traits.name = str(data.identifyName);
      if (isSet(data.identifyEmail)) traits.email = str(data.identifyEmail);
      const args = [str(data.identifyUid).trim()];
      if (Object.keys(traits).length > 0) args.push(traits);
      callLR('identify', args);
    } else {
      fail('identify skipped: user ID is required');
    }
  }

  if (data.trackEnabled) {
    if (isSet(data.trackName)) {
      const props = tableToObject(data.trackProperties);
      if (isSet(data.trackRevenue)) {
        const revenue = parseAmount(data.trackRevenue);
        if (revenue !== undefined) {
          props.revenue = revenue;
        } else {
          fail('revenue skipped: not a number', data.trackRevenue);
        }
      }
      const args = [str(data.trackName).trim()];
      if (Object.keys(props).length > 0) args.push(props);
      callLR('track', args);
    } else {
      fail('track skipped: event name is required');
    }
  }

  if (data.captureMessageEnabled) {
    if (isSet(data.message)) {
      const extra = {};
      const tags = tableToObject(data.messageTags);
      const extraData = tableToObject(data.messageExtra);
      if (Object.keys(tags).length > 0) extra.tags = tags;
      if (Object.keys(extraData).length > 0) extra.extra = extraData;
      callLR('captureMessage', [str(data.message), extra]);
    } else {
      fail('captureMessage skipped: message is required');
    }
  }
}

/* ---------- main ---------- */

// Init first, so actions of the same tag are buffered while the script loads.
let initResult;
let actionsDone = false;

function finish() {
  if (initResult === undefined || !actionsDone) return;
  if (initResult && !hasError) {
    data.gtmOnSuccess();
  } else {
    data.gtmOnFailure();
  }
}

if (data.initEnabled) {
  startInit(function (success) {
    initResult = success;
    finish();
  });
} else {
  initResult = true;
  drainPendingCalls();
}

runActions();
actionsDone = true;
finish();


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_lrAsyncScript"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.identify"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.init"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.track"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.captureMessage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.startNewSession"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.getSessionURL"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "LogRocket.uninstall"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.logr-in.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.logrocket.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.logrocket.io/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lr-ingest.io/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lr-in.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lr-in-prod.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lr-ingest.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.ingest-lr.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lr-intake.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.intake-lr.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.logr-ingest.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lrkt-in.com/LogRocket.min.js"
              },
              {
                "type": 1,
                "string": "https://cdn.lgrckt-in.com/LogRocket.min.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init loads script and calls init with app ID
  code: |-
    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.logr-in.com/LogRocket.min.js']);
    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Init options are mapped
  code: |-
    initData.scriptUrl = 'https://cdn.lgrckt-in.com/LogRocket.min.js';
    initData.release = '1.4.2';
    initData.rootHostname = '.example.com';
    initData.shouldCaptureIP = false;
    initData.consoleEnabled = false;
    initData.inputSanitizer = 'lipsum';
    initData.textSanitizer = true;
    initData.redactSelectors = '.private, #account';
    initData.networkEnabled = false;
    initData.mergeIframes = true;
    initData.childDomains = 'https://a.example.com,https://b.example.com';
    initData.serverURL = 'https://lr.example.com/i';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.lgrckt-in.com/LogRocket.min.js']);
    assertThat(lrCalls[0][2]).isEqualTo({
      release: '1.4.2',
      rootHostname: '.example.com',
      shouldCaptureIP: false,
      serverURL: 'https://lr.example.com/i',
      console: {isEnabled: false},
      dom: {inputSanitizer: 'lipsum', textSanitizer: true, redactSelectors: ['.private', '#account']},
      network: {isEnabled: false},
      mergeIframes: true,
      childDomains: ['https://a.example.com', 'https://b.example.com']
    });
- name: Sanitizers remove URL parameters, bodies and ignored requests
  code: |-
    initData.urlParamsToRemove = 'token, Email';
    initData.networkRequestMode = 'noBodyHeaders';
    initData.networkResponseMode = 'noBody';
    initData.networkIgnoreUrls = '/auth/';

    runCode(initData);
    const options = lrCalls[0][2];

    assertThat(options.browser.urlSanitizer('https://a.com/p?token=1&x=2&email=b#top'))
      .isEqualTo('https://a.com/p?x=2#top');
    assertThat(options.browser.urlSanitizer('https://a.com/p?token=1')).isEqualTo('https://a.com/p');
    assertThat(options.network.requestSanitizer({url: 'https://a.com/auth/login', body: 'pw'})).isEqualTo(null);
    assertThat(options.network.requestSanitizer({url: 'https://a.com/api', method: 'POST', body: 'x',
      headers: {a: '1'}})).isEqualTo({url: 'https://a.com/api', method: 'POST', body: null, headers: {}});
    assertThat(options.network.responseSanitizer({status: 200, body: 'x', headers: {a: '1'}}).body)
      .isEqualTo(undefined);
- name: Script load error fails tag
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertThat(lrCalls).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Missing app ID fails tag
  code: |-
    initData.appId = '';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Actions of init tag run after init in documented order
  code: |-
    initData.captureMessageEnabled = true;
    initData.message = 'Checkout failed';
    initData.messageTags = [{key: 'step', value: 'payment'}];
    initData.trackEnabled = true;
    initData.trackName = 'Purchase';
    initData.trackRevenue = '1.234,56';
    initData.trackProperties = [{key: 'coupon', value: true}];
    initData.identifyEnabled = true;
    initData.identifyUid = 'u-1';
    initData.identifyEmail = 'jane@example.com';
    initData.startNewSessionEnabled = true;

    runCode(initData);

    assertThat(lrCalls).isEqualTo([
      ['init', 'abc123/shop', {}],
      ['startNewSession'],
      ['identify', 'u-1', {email: 'jane@example.com'}],
      ['track', 'Purchase', {coupon: true, revenue: 1234.56}],
      ['captureMessage', 'Checkout failed', {tags: {step: 'payment'}}]
    ]);
- name: Actions before init are dropped
  code: |-
    runCode({trackEnabled: true, trackName: 'Early', trackProperties: []});
    assertThat(lrCalls).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    runCode(initData);
    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}]]);
- name: Actions while script is loading are buffered until init
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.trackEnabled = true;
    initData.trackName = 'Same tag';
    initData.trackProperties = [];

    runCode(initData);
    runCode({trackEnabled: true, trackName: 'Other tag', trackProperties: []});
    assertThat(lrCalls).isEqualTo([]);

    finishLoad();
    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}], ['track', 'Same tag'], ['track', 'Other tag']]);
- name: Actions of init tag without consent are dropped, also after later consent
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.trackEnabled = true;
    initData.trackName = 'Before consent';
    initData.trackProperties = [];
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', true);

    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}]]);
- name: Session URL is pushed to dataLayer for every session
  code: |-
    initData.sessionEventEnabled = true;
    initData.sessionEventName = 'logrocket_session';

    runCode(initData);
    sessionCallback('https://app.logrocket.com/abc123/shop/s/1');
    sessionCallback('https://app.logrocket.com/abc123/shop/s/2');

    assertThat(dataLayer).isEqualTo([
      {event: 'logrocket_session', logrocket_session_url: 'https://app.logrocket.com/abc123/shop/s/1'},
      {event: 'logrocket_session', logrocket_session_url: 'https://app.logrocket.com/abc123/shop/s/2'}
    ]);
- name: Invalid input is skipped and fails tag
  code: |-
    runCode(initData);
    runCode({identifyEnabled: true, identifyUid: '', trackEnabled: true, trackName: 'Buy', trackRevenue: 'abc',
      trackProperties: []});

    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}], ['track', 'Buy']]);
    assertApi('gtmOnFailure').wasCalled();
- name: GCM without consent does not load, consent granted later loads
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    listener('analytics_storage', true);
    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}]]);
- name: Manual consent false does not load
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'false';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
- name: Revoked consent uninstalls LogRocket and drops actions
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.sessionEventEnabled = true;
    let listener;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    runCode({trackEnabled: true, trackName: 'Later', trackProperties: []});
    sessionCallback('https://app.logrocket.com/abc123/shop/s/3');
    listener('analytics_storage', true);

    assertThat(lrCalls).isEqualTo([['init', 'abc123/shop', {}], ['getSessionURL'], ['uninstall']]);
    assertThat(dataLayer).isEqualTo([]);
- name: Consent revoked while loading skips init
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    let finishLoad;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });

    runCode(initData);
    listener('analytics_storage', false);
    finishLoad();

    assertThat(lrCalls).isEqualTo([]);
- name: LogRocket loaded by other code is used directly
  code: |-
    win.LogRocket = {identify: function () {}};

    runCode({initEnabled: true, appId: 'abc123/shop', consentMode: 'none', identifyEnabled: true,
      identifyUid: 'u-1', identifyTraits: []});

    assertThat(injected).isEqualTo([]);
    assertThat(lrCalls).isEqualTo([['identify', 'u-1']]);
    assertApi('gtmOnSuccess').wasCalled();
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let win = {};
  let dataLayer = [];
  let injected = [];
  let lrCalls = [];
  let sessionCallback;

  const initData = {
    initEnabled: true,
    appId: 'abc123/shop',
    consentMode: 'none',
    stopOnRevoke: true,
    shouldCaptureIP: true,
    shouldDebugLog: true,
    inputSanitizer: 'false',
    consoleEnabled: true,
    networkEnabled: true,
    networkRequestMode: 'full',
    networkResponseMode: 'full',
    sessionEventEnabled: false
  };

  const getType = require('getType');

  mock('copyFromWindow', function (path) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length; i++) {
      if (obj === undefined || obj === null) return undefined;
      obj = obj[parts[i]];
    }
    return obj;
  });

  // Records LogRocket calls; the getSessionURL callback is kept for the test.
  mock('callInWindow', function (path, a, b) {
    const call = [path.split('.')[1]];
    if (getType(a) === 'function') {
      sessionCallback = a;
    } else if (a !== undefined) {
      call.push(a);
    }
    if (b !== undefined) call.push(b);
    lrCalls.push(call);
  });

  mock('createQueue', function (name) {
    return function (obj) {
      dataLayer.push(obj);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    onSuccess();
  });


___NOTES___

Created on 05.12.2026, 22:09:12
