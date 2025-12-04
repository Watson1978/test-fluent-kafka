require 'rdkafka'
require 'logger'

puts "=== Kafka Kerberos Connection Test (rdkafka) ==="

config = {
  :"bootstrap.servers" => "kafka:9092",
  :"group.id" => "docker-client-group",

  :"security.protocol" => "sasl_plaintext",
  :"sasl.mechanisms" => "GSSAPI",
  :"sasl.kerberos.service.name" => "kafka",

  :"sasl.kerberos.keytab" => "/app/secrets/developer.keytab",
  :"sasl.kerberos.principal" => "developer@TEST.LOCAL",
}

begin
  consumer = Rdkafka::Config.new(config).consumer
  consumer.subscribe("test_topic")
  puts "Subscribed. Waiting for messages..."

  10.times do |i|
    begin
      msg = consumer.poll(1000)
      if msg
        puts "Received: #{msg.payload}"
      else
        print "."
      end
    rescue Rdkafka::RdkafkaError => e
      puts "\nError: #{e}"
    end
  end

  puts "\nTest finished successfully!"
  consumer.close

rescue => e
  puts "Critical Error: #{e.class} - #{e.message}"
end
