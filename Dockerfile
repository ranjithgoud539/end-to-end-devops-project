FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/end-to-end-devops-project-1.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]