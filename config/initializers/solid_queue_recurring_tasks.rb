Rails.application.config.after_initialize do
  # Simple background thread to run SyncJob every minute
  if Rails.env.development? || Rails.env.production?
    Rails.logger.info "Starting background thread for SyncJob (every minute)"
    
    Thread.new do
      loop do
        begin
          sleep 60  # Wait 60 seconds
          Rails.logger.info "Background thread triggering SyncJob at #{Time.current}"
          SyncJob.perform_later
        rescue => e
          Rails.logger.error "Failed to trigger SyncJob: #{e.message}"
        end
      end
    end
  end
end
