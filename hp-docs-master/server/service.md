% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

# サービス情報取得 API

サービスに関する情報を取得する

---
## サービス情報を取得する
### GET /v1/service/info

#### \[解説\]

パラメタもしくはログインしているサービスの公開情報を取得する
このメソッドはログイン状態に依らず使用可能

#### \[クエリパラメタ\]

    abbrev : {{str}}             # abbrev
    serviceid : {{str}}          # serviceのユーザID

* abbrev, serviceid 排他的に使用可能
* サービスでログインしている場合には両方を省略可能
* サービスでログインしている状態でも、abbrev, serviceidの指定を優先する

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]
例：

    {
      "status": "OK",
      "publicinfo": {
        "name": "HEALTHPLAYER",
        "title": "計測ステーション",
        "abbrev": "guest001",
        "mtime": "2016-07-04T07:51:52.861Z",
        "type": "service",
        "icon": "https://dev01.healthplayer.net/icons/healthplayer.jpg"
      },
      "features": {
        "require_customerid": true
      }
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * リクエストデータが不正
* 404 : Not Found
  * 指定のサービスが見つからない
