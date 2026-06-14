#!/bin/sh
#
# Copyright © 2015-2021 the original authors.
# Gradle wrapper script for Unix.

##############################################################################
# USAGE: ./gradlew [flags] [tasks]
# Open in Android Studio to auto-generate gradle wrapper files, or run:
# gradle wrapper --gradle-version 8.4
##############################################################################

# Attempt to set APP_HOME
DIRNAME="$(dirname "$0")"
APP_HOME="$(cd "$DIRNAME" && pwd)"

DEFAULT_JVM_OPTS="-Xmx64m -Xms64m"

JAVACMD="java"

# Resolve any symlinks
while [ -h "$JAVACMD" ] ; do
    ls="$(ls -ld "$JAVACMD")"
    link="$(expr "$ls" : '.*-> \(.*\)$')"
    if expr "$link" : '/.*' > /dev/null; then
        JAVACMD="$link"
    else
        JAVACMD="$(dirname "$JAVACMD")/$link"
    fi
done

exec "$JAVACMD" $DEFAULT_JVM_OPTS \
    -classpath "$APP_HOME/gradle/wrapper/gradle-wrapper.jar" \
    org.gradle.wrapper.GradleWrapperMain \
    "$@"
