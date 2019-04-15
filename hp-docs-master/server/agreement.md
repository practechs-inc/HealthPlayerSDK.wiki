% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

# 利用規約 API

## 利用規約の取得
### GET /v1/agreement

#### \[解説\]

利用規約を取得する

#### \[クエリパラメタ\]

    type : service, disclosure または両方(CSV)

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

利用規約をtext/htmlで返す

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * パラメータが不正
