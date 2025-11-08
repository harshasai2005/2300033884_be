# --- Stage 1: Build the Java application ---
# Use a Maven image to build the .jar file
FROM maven:3.9-eclipse-temurin-17 AS build

# Set the working directory
WORKDIR /app

# Copy the pom.xml and source code
# (Assuming 'pom.xml' is in the root and source is in 'travel_booking_backend')
COPY pom.xml .
COPY travel_booking_backend/ ./travel_booking_backend/

# Run the Maven build to create the .jar file
# -DskipTests speeds up the build by skipping tests
RUN mvn clean package -DskipTests

# --- Stage 2: Create the final, lightweight image ---
# Use a slim Java 17 runtime
FROM eclipse-temurin:17-jre-focal

WORKDIR /app

# Copy the .jar file built in Stage 1
# This will find the .jar file inside the 'target' directory
COPY --from=build /app/target/*.jar app.jar

# Expose the port your application runs on (default for Spring Boot is 8080)
EXPOSE 8080

# The command to run your application
ENTRYPOINT ["java", "-jar", "app.jar"]