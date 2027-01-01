# Gold & Silver • USD

A Flutter dashboard for two spot quotes with independent loading and a visible offline state. Prices are rounded to whole US dollars.

## Run locally

    flutter pub get
    flutter test
    flutter run --dart-define=METALS_API_BASE=https://your-backend.example/quotes/

Use an HTTPS backend you control. It must serve GET endpoints at XAU/USD/ and XAG/USD/ relative to that base, returning a JSON object with a positive numeric price. With no backend the dashboard displays dashes.

Keep any upstream provider token on the server. Flutter builds, including compile-time defines, are readable by end users. Revoke any previously embedded provider credential before connecting the service.
