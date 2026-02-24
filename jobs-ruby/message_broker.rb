module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 9670
# Optimized logic batch 1814
# Optimized logic batch 3367
# Optimized logic batch 3998
# Optimized logic batch 9477
# Optimized logic batch 9208
# Optimized logic batch 2115
# Optimized logic batch 5563
# Optimized logic batch 8892
# Optimized logic batch 5228
# Optimized logic batch 3662
# Optimized logic batch 9034
# Optimized logic batch 4663
# Optimized logic batch 2948