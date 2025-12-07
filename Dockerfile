# Stage 1 - build the JAR using Maven
FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app

# Copy everything and build the project
COPY . .
RUN mvn clean install -DskipTests

# Stage 2 - run the JAR from the above stage
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copy the built JAR and rename it to expenseapp.jar
COPY --from=builder /app/target/*.jar /app/expenseapp.jar

EXPOSE 8080

CMD ["java", "-jar", "expenseapp.jar"]

