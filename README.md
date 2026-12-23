## [REST API](http://localhost:8080/doc)

## Концепция:

- Spring Modulith
    - [Spring Modulith: достигли ли мы зрелости модульности](https://habr.com/ru/post/701984/)
    - [Introducing Spring Modulith](https://spring.io/blog/2022/10/21/introducing-spring-modulith)
    - [Spring Modulith - Reference documentation](https://docs.spring.io/spring-modulith/docs/current-SNAPSHOT/reference/html/)

```
  url: jdbc:postgresql://localhost:5432/jira
  username: jira
  password: JiraRush
```

- Есть 2 общие таблицы, на которых не fk
    - _Reference_ - справочник. Связь делаем по _code_ (по id нельзя, тк id привязано к окружению-конкретной базе)
    - _UserBelong_ - привязка юзеров с типом (owner, lead, ...) к объекту (таска, проект, спринт, ...). FK вручную будем
      проверять

## Аналоги

- https://java-source.net/open-source/issue-trackers

## Тестирование

- https://habr.com/ru/articles/259055/

## Docker

Запуск сервера в контейнері при запущеному `postgres-db` на порту 5432):

```
mvn clean package -DskipTests
docker build -t jirarush .
docker run -d -p 8080:8080 --name jirarush `
  -e SPRING_DATASOURCE_URL=jdbc:postgresql://host.docker.internal:5432/jira `
  -e DB_USERNAME -e DB_PASSWORD `
  -e GITHUB_CLIENT_ID -e GITHUB_CLIENT_SECRET `
  -e GOOGLE_CLIENT_ID -e GOOGLE_CLIENT_SECRET `
  -e GITLAB_CLIENT_ID -e GITLAB_CLIENT_SECRET `
  -e MAIL_USERNAME -e MAIL_PASSWORD `
  jirarush
```

Змінні оточення :
`DB_USERNAME`, `DB_PASSWORD`, `GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET`,
`GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GITLAB_CLIENT_ID`, `GITLAB_CLIENT_SECRET`,
`MAIL_USERNAME`, `MAIL_PASSWORD`.


Список выполненных задач:
```
  1.  Онбординг: розібрано структуру проєкту.
  2.  Видалено соціальні мережі VK та Yandex.
  3.  Чутливі дані винесено в `secret.properties`, значення читаються зі змінних оточення.
  5.  Тести для `ProfileRestController` (успішні й неуспішні сценарії).
  6.  Рефакторинг `FileUtil#upload` на `java.nio` (`Path`, `Files`).
  8.  Підрахунок часу в роботі та на тестуванні: `ActivityService#getTimeInProgress`, `#getTimeInTesting` + 3 записи `ACTIVITY` у `changelog.sql`.
  9.  `Dockerfile` для основного сервера.
  10. `docker-compose.yml`: сервер + PostgreSQL + nginx (`config/nginx.conf`).
```