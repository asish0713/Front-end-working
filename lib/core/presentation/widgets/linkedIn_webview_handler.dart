import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:uuid/uuid.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// LinkedIn configuration class
///
/// [clientId] is required, you can get it from your LinkedIn developer account
/// [clientSecret] is required, you can get it from your LinkedIn developer account
/// [redirectUrl] is required, you can get it from your LinkedIn developer account
/// [scopes] is optional, you can pass any scopes
///
/// [initialUrl] is used to initialize the LinkedIn API
class LinkedInConfig {
  LinkedInConfig({
    required this.clientId,
    required this.redirectUrl,
    this.scopes = const ['openid', 'profile', 'email'],
  }) : _state = const Uuid().v4();

  final String clientId;
  final String redirectUrl;
  final List<String> scopes;
  final String _state;

  String get initialUrl =>
      'https://www.linkedin.com/oauth/v2/authorization?'
      'response_type=code'
      '&client_id=$clientId'
      '&redirect_uri=$redirectUrl'
      '&state=$_state'
      '&scope=${scopes.join('%20')}';
}

class LinkedInResponse {
  final String? token;
  final String? error;

  LinkedInResponse({required this.token, required this.error});
}

/// Class will fetch code and access token from the user
/// It will show web view so that we can access to linked in auth page
///
/// [getUserProfile] is required, if you want to get the user profile
/// [appBar] is optional, if you want to show custom app bar
/// [destroySession] is optional, if you want to destroy the session after getting the user profile or auth token
class LinkedInWebViewHandler extends BasePage {
  const LinkedInWebViewHandler({
    super.key,
    this.appBar,
    this.destroySession = true,
    required this.initialUrl,
    required this.redirectUrl,
  });

  final bool destroySession;
  final PreferredSizeWidget? appBar;
  final String initialUrl;
  final String redirectUrl;

  @override
  Widget build(BuildContext context) {
    return _LinkedInWebViewHandler(
      initialUrl: initialUrl,
      redirectUrl: redirectUrl,
      appBar: appBar,
      destroySession: destroySession,
    );
  }
}

class _LinkedInWebViewHandler extends StatefulWidget {
  const _LinkedInWebViewHandler({
    this.appBar,
    this.destroySession = true,
    required this.initialUrl,
    required this.redirectUrl,
  });

  final bool destroySession;
  final PreferredSizeWidget? appBar;
  final String initialUrl;
  final String redirectUrl;

  @override
  State<StatefulWidget> createState() {
    return _LinkedInWebViewHandlerState();
  }
}

class _LinkedInWebViewHandlerState extends State<_LinkedInWebViewHandler> {
  late WebViewController _controller;

  @override
  void initState() {
    _controller = _createController();
    distroyCache();
    super.initState();
  }

  @override
  void dispose() {
    distroyCache();
    super.dispose();
  }

  WebViewController _createController() {
    return WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) async {
            final isMatch = request.url.startsWith(widget.redirectUrl);
            if (isMatch) {
              await authorizeUser(request.url);
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.initialUrl));
  }

  Future<void> clearCache() async {
    debugPrint('LinkedInAuth-steps: cache clearing... ');
    await WebViewCookieManager().clearCookies();
    _controller
      ..clearLocalStorage()
      ..clearCache();
  }

  Future<void> authorizeUser(String url) async {
    try {
      final uri = Uri.parse(url);
      final code = uri.queryParameters['code'];
      final error = uri.queryParameters['error'];

      if (mounted) {
        Navigator.of(
          context,
        ).pop(LinkedInResponse(token: code, error: error ?? 'Unknown error'));
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(
          context,
        ).pop(LinkedInResponse(error: e.toString(), token: null));
      }
    }
  }

  void distroyCache() {
    if (widget.destroySession) {
      clearCache();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: widget.appBar,
        body: WebViewWidget(controller: _controller),
      ),
    );
  }
}
