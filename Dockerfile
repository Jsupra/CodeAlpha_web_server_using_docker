FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /workspace

COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn package -DskiTtests -B

FROM eclipse-temurin:17-jre-ubi9-minimal

LABEL maintainer="supra" \
      version="1" \
      description="simple java server for my course."

WORKDIR /app
COPY --from=build --chown=1001:0 /workspace/target/java-1.0-SNAPSHOT.jar /app/app.jar

USER 1001

EXPOSE 7070
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD ["/bin/bash", "-c", "exec 3<>/dev/tcp/127.0.0.1/8080 && printf 'GET /health HTTP/1.0\r\nHost: localhost\r\n\r\n' >&3 && read -r status <&3 && [[ \"$status\" == *\"200\"* ]]"]
ENTRYPOINT ["java", "-jar", "/app/app.jar"]




