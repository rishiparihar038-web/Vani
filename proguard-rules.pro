# Keep Room entities & DAOs
-keep class com.vani.assistant.data.local.db.** { *; }

# Keep Retrofit / Gson models
-keep class com.vani.assistant.data.remote.** { *; }
-keepattributes Signature
-keepattributes *Annotation*

# Security: Strip debug logs in release builds
-assumenosideeffects class android.util.Log {
    public static boolean isLoggable(java.lang.String, int);
    public static int v(...);
    public static int i(...);
    public static int w(...);
    public static int d(...);
}
