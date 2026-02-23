# Maps MVP (Vue + Rails + PostgreSQL + PostGIS)

Vue フロントエンドで地図を表示し、Rails API から中心座標と地点情報を取得する最小構成の MVP です。

## 構成

- `frontend`: Vue 3 + TypeScript + Vite + Leaflet
- `backend`: Ruby on Rails API (PostGIS 対応)
- `db`: PostgreSQL + PostGIS

## 起動手順

```bash
docker compose up -d
```

## アクセス先

- フロントエンド: `http://localhost:15173`
- Rails API: `http://localhost:13000`
- API(地点一覧): `http://localhost:13000/api/map_locations`
- Postgres(PostGIS): `localhost:55432`

## 停止

```bash
docker compose down
```

## 補足

- 初期データとして `Tokyo Station` の地点を seed 登録しています。
- 既存ローカル環境とのポート衝突を避けるため、一般的な `3000/5173/5432` ではなく `13000/15173/55432` を使用しています。
