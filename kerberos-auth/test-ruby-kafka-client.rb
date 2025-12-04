require 'kafka'
require 'logger'

system "kinit -kt /app/secrets/developer.keytab developer@TEST.LOCAL"

logger = Logger.new($stdout)
logger.level = Logger::INFO

puts "=== Kafka Kerberos Connection Test (ruby-kafka) ==="

begin
  kafka = Kafka.new(
    seed_brokers: ['kafka:9092'],
    logger: logger,

    sasl_gssapi_keytab:    '/app/secrets/developer.keytab',
    sasl_gssapi_principal: 'developer@TEST.LOCAL',

    sasl_over_ssl: false,
  )

  puts "1. Fetching Metadata..."

  kafka.each_message(topic: "test_topic", max_wait_time: 2) do |message|
    puts message.value
  end

  puts "SUCCESS: Connection and Authentication successful!"

rescue => e
  puts "ERROR: #{e.class}"
  puts e.message
  puts e.backtrace
end
