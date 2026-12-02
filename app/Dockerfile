FROM gradle:8.10-jdk17 AS build
WORKDIR /src
COPY . .
RUN gradle bootJar --no-daemon -x test

FROM eclipse-temurin:17-jdk-alpine AS jre
RUN jlink --add-modules java.se,jdk.unsupported,jdk.crypto.ec,jdk.management,jdk.naming.dns,jdk.zipfs \
    --strip-debug --no-man-pages --no-header-files --compress=2 --output /jre

FROM alpine:3.20
RUN addgroup -g 1001 app && adduser -D -u 1001 -G app app
COPY --from=jre /jre /opt/jre
WORKDIR /app
COPY --from=build /src/build/libs/*.jar app.jar
USER 1001
EXPOSE 8080
ENTRYPOINT ["/opt/jre/bin/java","-jar","/app/app.jar"]
