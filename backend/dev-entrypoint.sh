#!/bin/sh
set -eu

cd /app

last_compile_marker="/tmp/perfume-backend-last-compile"

echo "Starting backend in development mode..."
./mvnw -q compile
touch "$last_compile_marker"

./mvnw spring-boot:run &
app_pid="$!"

trap 'kill "$app_pid" 2>/dev/null || true; exit 0' INT TERM

while kill -0 "$app_pid" 2>/dev/null; do
    if find src/main/java src/main/resources pom.xml -type f -newer "$last_compile_marker" | grep -q .; then
        echo "Backend source changed. Recompiling..."
        if ./mvnw -q compile; then
            touch "$last_compile_marker"
            echo "Recompiled. Spring Boot devtools will restart the app."
        else
            echo "Compile failed. Fix the error and save again."
            touch "$last_compile_marker"
        fi
    fi

    sleep 1
done

wait "$app_pid"
