FROM eclipse-temurin:17-jre

WORKDIR /app

COPY target/devsecops-poc-1.0-SNAPSHOT.jar app.jar

COPY target/dependency/ lib/

ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "App"]