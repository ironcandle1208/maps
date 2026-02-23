# Phase1: 地図表示MVP

## 目的

Vue 画面で地図を表示し、Rails API から取得した地点データをマーカー表示する。

## 実装内容

- Rails API に `GET /api/map_locations` を追加
- PostGIS 拡張を有効化し、`map_locations` テーブルに `st_point` 座標を保存
- seed で `Tokyo Station` を初期登録
- Vue で Leaflet 地図を表示し、API の地点をマーカー描画
- Docker Compose で `db / backend / frontend` を一括起動可能化

## APIレスポンス例

```json
{
  "center": {
    "lat": 35.681236,
    "lng": 139.767125
  },
  "zoom": 13,
  "locations": [
    {
      "id": 1,
      "name": "Tokyo Station",
      "latitude": 35.681236,
      "longitude": 139.767125
    }
  ]
}
```

## 次フェーズ候補

- 地点 CRUD API の追加
- 地図上クリックで地点登録
- 認証導入とユーザーごとの地点管理
