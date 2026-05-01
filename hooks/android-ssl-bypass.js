/*
 * Generic Android TLS pinning bypass template for authorized testing.
 * Prefer app-specific hooks from Blutter output when available.
 */
Java.perform(function () {
  function safeHook(name, fn) {
    try {
      fn();
      console.log('[ssl-bypass] hooked ' + name);
    } catch (e) {
      console.log('[ssl-bypass] skip ' + name + ': ' + e);
    }
  }

  safeHook('TrustManagerImpl.checkTrustedRecursive', function () {
    var TrustManagerImpl = Java.use('com.android.org.conscrypt.TrustManagerImpl');
    TrustManagerImpl.checkTrustedRecursive.implementation = function () {
      return Java.use('java.util.ArrayList').$new();
    };
  });

  safeHook('TrustManagerImpl.verifyChain', function () {
    var TrustManagerImpl = Java.use('com.android.org.conscrypt.TrustManagerImpl');
    TrustManagerImpl.verifyChain.implementation = function (chain) {
      return chain;
    };
  });

  safeHook('OkHttp CertificatePinner.check', function () {
    var CertificatePinner = Java.use('okhttp3.CertificatePinner');
    CertificatePinner.check.overload('java.lang.String', 'java.util.List').implementation = function () {
      return;
    };
  });

  safeHook('TrustKit pinning', function () {
    var TrustKit = Java.use('com.datatheorem.android.trustkit.pinning.OkHostnameVerifier');
    TrustKit.verify.overload('java.lang.String', 'javax.net.ssl.SSLSession').implementation = function () {
      return true;
    };
  });

  safeHook('HostnameVerifier', function () {
    var HttpsURLConnection = Java.use('javax.net.ssl.HttpsURLConnection');
    HttpsURLConnection.setDefaultHostnameVerifier.implementation = function () {
      return;
    };
  });
});

