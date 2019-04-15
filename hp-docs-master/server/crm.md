% REST API for HEALTHPLAYER

## CRM サービス連携 API

CRM システムで利用する、サービスログインなどの機能を提供する API です。


### GET /service/login

#### \[クエリパラメタ\]

    sectionid={{str}}                       # 店舗IDとして使用
    secret={{str}}                          # 店舗パスワードとして使用
    calback={{str}}                         # クロスドメインアクセス用のコールバック名

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ(callback 指定なし)\]

    {
      "status": {{status}},                 # API の実行結果
      "servicekey": {{str}},                # サービスの暗号化キー
      "company": {{str}},                   # 事業者名
      "service": {{str}},                   # サービス名
      "section": {{str}},                   # サービスを提供する店舗
      "license": {{str}}                    # SDK ライセンス文字列
    }

#### \[レスポンスデータ(callback 指定あり)\]

    {{callback::str}}(
    {
      "status": {{status}},                 # API の実行結果
      "servicekey": {{str}},                # サービスの暗号化キー
      "company": {{str}},                   # 事業者名
      "service": {{str}},                   # サービス名
      "section": {{str}},                   # サービスを提供する店舗
      "license": {{str}}                    # SDK ライセンス文字列
    }
    );

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 500 : Internal Error

