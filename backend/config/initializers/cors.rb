# フロントエンド(Vue)からRails APIへアクセスするためのCORS設定。
Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins ENV.fetch("FRONTEND_ORIGIN", "http://localhost:15173")

    resource "/api/*",
      headers: :any,
      methods: %i[get options head]
  end
end
