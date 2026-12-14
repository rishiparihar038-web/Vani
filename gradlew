#!/bin/sh

##############################################################################
# Gradle start up script for POSIX with automatic wrapper JAR bootstrap.
##############################################################################

APP_HOME=$(cd "${0%/*}" && pwd -P) || exit
CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

if [ -n "$JAVA_HOME" ] ; then
    JAVACMD=$JAVA_HOME/bin/java
else
    JAVACMD=java
fi

if [ ! -f "$CLASSPATH" ]; then
    mkdir -p "$APP_HOME/gradle/wrapper"
    WRAPPER_URL="https://raw.githubusercontent.com/gradle/gradle/v8.11.1/gradle/wrapper/gradle-wrapper.jar"
    echo "gradle-wrapper.jar not found. Downloading official Gradle wrapper..."
    if command -v curl >/dev/null 2>&1; then
        curl -fL --retry 3 -o "$CLASSPATH" "$WRAPPER_URL" || rm -f "$CLASSPATH"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$CLASSPATH" "$WRAPPER_URL" || rm -f "$CLASSPATH"
    fi
fi

if [ ! -f "$CLASSPATH" ]; then
    echo "ERROR: Could not find or download gradle/wrapper/gradle-wrapper.jar."
    echo "Please download it manually from https://raw.githubusercontent.com/gradle/gradle/v8.11.1/gradle/wrapper/gradle-wrapper.jar"
    exit 1
fi

exec "$JAVACMD" -Xmx64m -Xms64m \
    -Dorg.gradle.appname=gradlew \
    -classpath "$CLASSPATH" \
    org.gradle.wrapper.GradleWrapperMain \
    "$@"
