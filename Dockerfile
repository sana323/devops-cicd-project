FROM eclipse-temurin:21-jdk

WORKDIR /app

COPY app/Main.java .

RUN javac Main.java

CMD ["java", "Main"]