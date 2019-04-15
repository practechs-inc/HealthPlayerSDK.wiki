% REST API for HEALTHPLAYER

## 地理情報参照 API

ユーザの位置情報を基に、地域情報を参照する機能です。
端末上で GPS から取得した位置情報をもとに、その地域の情報を取得するために
使用します。


### GET /v1/gis/near

#### \[解説\]

位置情報をもとに、その地域の情報を取得します。

#### \[クエリパラメタ\]

    location={{location}}                   # 端末上で GPS から取得した位置情報 (緯度・経度)
    distance={{float}}                      # 取得する地域情報の距離上限

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "addr": {{str}},                      # 地域情報
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
