#!/bin/sh
set -eu

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOMCAT_DIR="$PROJECT_DIR/apache-tomcat-10.1.52"
CONNECTOR_JAR="$PROJECT_DIR/mysql-connector-j-9.6.0/mysql-connector-j-9.6.0.jar"
APP_NAME="FlightBookingSystem"
BUILD_DIR="$PROJECT_DIR/target/$APP_NAME"

echo "Cleaning previous build"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/WEB-INF/classes" "$BUILD_DIR/WEB-INF/lib"

echo "Copying web resources"
cp -R "$PROJECT_DIR/src/main/webapp/." "$BUILD_DIR/"

echo "Compiling Java sources against local Tomcat"
javac \
  -cp "$TOMCAT_DIR/lib/servlet-api.jar:$CONNECTOR_JAR" \
  -d "$BUILD_DIR/WEB-INF/classes" \
  $(find "$PROJECT_DIR/src/main/java" -name '*.java' | sort)

echo "Copying MySQL connector"
cp "$CONNECTOR_JAR" "$BUILD_DIR/WEB-INF/lib/"

echo "Deploying exploded application to local Tomcat"
rm -rf "$TOMCAT_DIR/webapps/$APP_NAME"
cp -R "$BUILD_DIR" "$TOMCAT_DIR/webapps/$APP_NAME"

echo "Build complete"
echo "Application deployed at: $TOMCAT_DIR/webapps/$APP_NAME"
echo "Start Tomcat with: sh $TOMCAT_DIR/bin/catalina.sh run"
