# Образ лише з Java 17 (JRE) — компілятор у контейнері не потрібен
FROM eclipse-temurin:17-jre

# Робоча тека. Від неї рахуються шляхи ./resources/... (ThymeleafConfig, MvcConfig)
WORKDIR /app

# Готовий jar, зібраний командою mvn clean package
COPY target/jira-1.0.jar jira.jar

# Шаблони сторінок, листи і статика: застосунок читає їх з диска, а не з jar
COPY resources ./resources

# Порт, на якому слухає Spring Boot
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "jira.jar"]
