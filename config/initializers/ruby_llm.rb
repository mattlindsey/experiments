# RubyLLM.configure do |config|
#  config.openrouter_api_key = ENV["OPENROUTER_API_KEY"] || Rails.application.credentials.dig(:openrouter, :api_key)
#  config.default_model = "anthropic/claude-sonnet-4-6"
# end
RubyLLM.configure do |config|
  config.openai_api_key = ENV["OPENAI_API_KEY"]
  config.use_new_acts_as = true
end
