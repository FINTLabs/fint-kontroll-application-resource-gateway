FROM gradle:9.9.3-jdk21@sha256:6ff88c00498d0330eb2b2c23087cbcff90b12a2c5ac07c80ad55c1fe4de0d36a as builder
USER root
COPY . .
RUN gradle --no-daemon build

FROM gcr.io/distroless/java21@sha256:29750d2a367acdc928604e0e188e7ca8025ee29b0e6d19eae15a72e4e43dc8fe
ENV JAVA_TOOL_OPTIONS -XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-application-resource-gateway-*.jar /data/app.jar
CMD ["/data/app.jar"]
