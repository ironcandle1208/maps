# Walkthrough: Vue + Rails + PostGIS 地図表示MVP

## 背景

- リポジトリが空の状態だったため、MVPとしてバックエンド/フロントエンドを新規作成した。
- 要件は「まずは単純な地図表示のみ」だったため、地点1件を表示する最小機能に絞って実装した。

## 実施内容

1. Rails API プロジェクトを `backend` に生成
2. Vue 3 + TypeScript プロジェクトを `frontend` に生成
3. Rails 側に PostGIS 対応を追加
   - `activerecord-postgis-adapter` 導入
   - DB adapter を `postgis` に変更
   - `postgis` extension を有効化する migration 追加
   - `map_locations` テーブル (`st_point`) 追加
   - `MapLocation` モデル追加
   - `GET /api/map_locations` 追加
   - seed で `Tokyo Station` を登録
4. Vue 側に Leaflet 地図表示を追加
   - API呼び出しサービスを実装
   - 地図初期化とマーカー描画コンポーネントを実装
5. `docker-compose.yml` を追加し、`db / backend / frontend` を一括起動可能にした
6. ドキュメントを `README.md` と `docs/Phase1/mvp_map_display.md` に整備

## 技術的判断

- 地図描画ライブラリは MVP で扱いやすい `Leaflet` を採用
- API障害時でも地図の見た目確認を続行できるよう、フロント側でフォールバック中心座標を実装
- フロントのAPI接続先既定値を `http://localhost:13000` に設定し、Compose構成と整合
- CORS既定値を `http://localhost:15173` に設定し、Compose構成と整合
- ローカル既存環境との衝突回避のため、公開ポートを以下に変更
  - Rails: `13000`
  - Vue: `15173`
  - Postgres: `55432`

## 動作確認

- `npm run build` (frontend) 成功
- `docker compose up -d` 成功
- `curl http://localhost:13000/up` で 200 応答
- `curl http://localhost:13000/api/map_locations` で地点JSON応答を確認
- `curl http://localhost:15173` で Vue 開発サーバ応答を確認

## 今後の拡張候補

- 地点の追加/更新/削除API
- 地図操作イベントからの地点登録
- 地点検索と空間クエリ（半径検索など）
