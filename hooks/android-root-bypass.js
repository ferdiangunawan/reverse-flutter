/*
 * Generic root/emulator check bypass template for authorized testing.
 * Add app-specific classes from JADX/Blutter after identifying checks.
 */
Java.perform(function () {
  var suspicious = [
    '/system/app/Superuser.apk',
    '/sbin/su',
    '/system/bin/su',
    '/system/xbin/su',
    '/data/local/xbin/su',
    '/data/local/bin/su',
    '/system/sd/xbin/su',
    '/system/bin/failsafe/su',
    '/data/local/su',
    '/su/bin/su'
  ];

  function containsSuspicious(path) {
    if (!path) return false;
    return suspicious.indexOf(path.toString()) !== -1 || path.toString().indexOf('magisk') !== -1;
  }

  try {
    var File = Java.use('java.io.File');
    var fileExists = File.exists;
    fileExists.implementation = function () {
      var path = this.getAbsolutePath();
      if (containsSuspicious(path)) {
        console.log('[root-bypass] File.exists false for ' + path);
        return false;
      }
      return fileExists.call(this);
    };
  } catch (e) {
    console.log('[root-bypass] File.exists hook failed: ' + e);
  }

  try {
    var Runtime = Java.use('java.lang.Runtime');
    var execString = Runtime.exec.overload('java.lang.String');
    execString.implementation = function (cmd) {
      if (cmd && (cmd.indexOf('su') !== -1 || cmd.indexOf('getprop') !== -1 || cmd.indexOf('mount') !== -1)) {
        console.log('[root-bypass] Runtime.exec replaced: ' + cmd);
        return execString.call(this, 'true');
      }
      return execString.call(this, cmd);
    };
  } catch (e) {
    console.log('[root-bypass] Runtime.exec hook failed: ' + e);
  }

  try {
    var Build = Java.use('android.os.Build');
    Build.TAGS.value = 'release-keys';
  } catch (e) {
    console.log('[root-bypass] Build.TAGS hook failed: ' + e);
  }
});
