/*
 * Lightweight runtime observability hook.
 * Use this to confirm hooks are loading before adding app-specific logic.
 */
Java.perform(function () {
  console.log('[flutter-observability] package hooks loaded');

  try {
    var Log = Java.use('android.util.Log');
    Log.d.overload('java.lang.String', 'java.lang.String').implementation = function (tag, msg) {
      console.log('[log.d] ' + tag + ': ' + msg);
      return this.d(tag, msg);
    };
  } catch (e) {
    console.log('[flutter-observability] android.util.Log hook skipped: ' + e);
  }
});

