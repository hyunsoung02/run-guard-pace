#!/bin/sh
set -eu
cd "$(dirname "$0")"
export CATALINA_HOME="${CATALINA_HOME:-$HOME/Downloads/apache-tomcat-10.1.61}"
export CATALINA_BASE="$PWD/build"
export CATALINA_OPTS="${CATALINA_OPTS:+$CATALINA_OPTS }-Dorg.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true"
app="$CATALINA_BASE/webapps/run-guard-pace"

mkdir -p build/conf build/logs build/temp build/work "$app/WEB-INF/classes"
cp "$CATALINA_HOME"/conf/*.properties "$CATALINA_HOME/conf/web.xml" server.xml build/conf/
cp -R web/. "$app/"
javac --release 17 -encoding UTF-8 -cp "$CATALINA_HOME/lib/servlet-api.jar" \
    -d "$app/WEB-INF/classes" src/PaceServlet.java

exec "$CATALINA_HOME/bin/catalina.sh" run
