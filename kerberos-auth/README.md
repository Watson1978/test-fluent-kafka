# How to use

Run docker
```
$ docker compose up -d --build
```

Create kafka topic
```
$ ./topic-create.sh
```

Test
```
$ docker compose exec test-client ruby test-rdkafka-client.rb

or

$ docker compose exec test-client ruby test-ruby-kafka-client.rb
```