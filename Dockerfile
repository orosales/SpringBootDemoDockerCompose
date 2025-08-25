FROM eclipse-temurin:17-jdk-alpine


# Install PostgreSQL client for pg_isready
RUN apk add --no-cache postgresql-client


# Set the working directory
WORKDIR /app

# Copy the JAR file built by Maven or Gradle into the image
COPY target/demo1-0.0.1-SNAPSHOT.jar app.jar

# Copy the wait script
COPY wait-for.sh /wait-for.sh
RUN chmod +x /wait-for.sh

# Expose the port (match the port in application.properties, e.g. 9090)
EXPOSE 9095

# Run the app
#ENTRYPOINT ["java", "-jar", "app.jar"]
#ENTRYPOINT ["java", "-Dspring.profiles.active=docker", "-jar", "app.jar"]
#ENTRYPOINT ["/wait-for.sh", "db", "java", "-Dspring.profiles.active=docker", "-jar", "app.jar"]
# Run wait-for and then your app
ENTRYPOINT ["/wait-for.sh", "db", "5432", "--", "java", "-Dspring.profiles.active=docker", "-jar", "app.jar"]
